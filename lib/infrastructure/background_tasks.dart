import 'package:flutter/widgets.dart';
import 'package:timezone/data/latest.dart' as timezone_data;
import 'package:workmanager/workmanager.dart';

import '../application/strategy_monitor.dart';
import '../data/database/app_database.dart';
import '../data/market_repository.dart';
import '../data/providers/data_bursatil_provider.dart';
import '../data/providers/twelve_data_provider.dart';
import '../data/secure_credentials.dart';
import '../domain/market_data_provider.dart';
import 'market_calendar.dart';
import 'notification_service.dart';

const hourlyMarketRefreshTask = 'hourly-market-refresh';

@pragma('vm:entry-point')
void backgroundCallbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    if (task != hourlyMarketRefreshTask) return true;
    WidgetsFlutterBinding.ensureInitialized();
    timezone_data.initializeTimeZones();

    final database = AppDatabase();
    try {
      final repository = MarketRepository(
        database: database,
        providers: CompositeMarketDataProvider(
          unitedStates: TwelveDataProvider(),
          mexico: DataBursatilProvider(),
        ),
        credentials: SecureCredentials(),
      );
      await repository.initialize();
      if (await database.readSetting('automatic_refresh_enabled') == 'false') {
        return true;
      }

      final now = DateTime.now().toUtc();
      const calendar = MarketCalendar();
      var pricesRefreshed = false;
      if (calendar.isAnyMarketOpen(now)) {
        final candidateIds = await database.latestCandidateIds();
        final positionIds = await repository.openPositionIds();
        await repository.refreshPriorityQuotes(
          candidateIds: candidateIds,
          positionIds: positionIds,
        );
        pricesRefreshed = true;
      } else if (calendar.areMarketsClosedAfterSession(now) &&
          await repository.isDailyRefreshDue()) {
        final outcome = await repository.refreshDaily();
        pricesRefreshed = true;
        if (outcome.updated > 0) {
          final notifications = NotificationService();
          await notifications.initialize();
          await StrategyMonitor(
            database: database,
            repository: repository,
            notifications: notifications,
          ).evaluate(notify: true);
        }
      }
      if (pricesRefreshed) {
        final portfolioAlerts = await repository.evaluatePortfolioAlerts();
        if (portfolioAlerts.messages.isNotEmpty &&
            await database.readSetting('notifications_enabled') != 'false') {
          final notifications = NotificationService();
          await notifications.showPortfolioAlerts(portfolioAlerts.messages);
          await database.markAlertsNotified(portfolioAlerts.keys);
        }
      }
      await database.writeSetting('last_background_run', now.toIso8601String());
      return true;
    } catch (_) {
      return false;
    } finally {
      await database.close();
    }
  });
}

Future<void> configureBackgroundWork() async {
  await Workmanager().initialize(backgroundCallbackDispatcher);
  await Workmanager().registerPeriodicTask(
    'market-refresh-hourly',
    hourlyMarketRefreshTask,
    frequency: const Duration(hours: 1),
    constraints: Constraints(networkType: NetworkType.connected),
    existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
    backoffPolicy: BackoffPolicy.exponential,
    backoffPolicyDelay: const Duration(minutes: 15),
  );
}
