import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database/app_database.dart';
import '../data/market_repository.dart';
import '../data/providers/data_bursatil_provider.dart';
import '../data/providers/twelve_data_provider.dart';
import '../data/secure_credentials.dart';
import '../domain/market_data_provider.dart';
import '../infrastructure/notification_service.dart';
import 'app_controller.dart';
import 'app_state.dart';

final notificationService = NotificationService();

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final credentialsProvider = Provider<SecureCredentials>(
  (ref) => SecureCredentials(),
);

final marketRouterProvider = Provider<MarketDataRouter>(
  (ref) => CompositeMarketDataProvider(
    unitedStates: TwelveDataProvider(),
    mexico: DataBursatilProvider(),
  ),
);

final marketRepositoryProvider = Provider<MarketRepository>(
  (ref) => MarketRepository(
    database: ref.watch(databaseProvider),
    providers: ref.watch(marketRouterProvider),
    credentials: ref.watch(credentialsProvider),
  ),
);

final appControllerProvider = StateNotifierProvider<AppController, AppState>((
  ref,
) {
  final controller = AppController(
    repository: ref.watch(marketRepositoryProvider),
    database: ref.watch(databaseProvider),
    notifications: notificationService,
  );
  unawaited(controller.initialize());
  return controller;
});
