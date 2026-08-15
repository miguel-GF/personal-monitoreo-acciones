import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:monitoreoacciones/application/app_controller.dart';
import 'package:monitoreoacciones/application/providers.dart';
import 'package:monitoreoacciones/data/database/app_database.dart';
import 'package:monitoreoacciones/data/market_repository.dart';
import 'package:monitoreoacciones/data/providers/data_bursatil_provider.dart';
import 'package:monitoreoacciones/data/providers/twelve_data_provider.dart';
import 'package:monitoreoacciones/data/secure_credentials.dart';
import 'package:monitoreoacciones/domain/market_data_provider.dart';
import 'package:monitoreoacciones/infrastructure/notification_service.dart';
import 'package:monitoreoacciones/presentation/app.dart';

void main() {
  testWidgets('muestra cuatro destinos principales sin menus anidados', (
    tester,
  ) async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    final controller = AppController(
      repository: MarketRepository(
        database: database,
        providers: CompositeMarketDataProvider(
          unitedStates: TwelveDataProvider(),
          mexico: DataBursatilProvider(),
        ),
        credentials: SecureCredentials(),
      ),
      database: database,
      notifications: NotificationService(),
    );
    addTearDown(() async {
      await database.close();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appControllerProvider.overrideWith((ref) => controller)],
        child: const MonitorApp(),
      ),
    );

    expect(find.text('Inicio'), findsNWidgets(2));
    expect(find.text('Universo'), findsOneWidget);
    expect(find.text('Candidatas'), findsOneWidget);
    expect(find.text('Ajustes'), findsOneWidget);
    expect(find.byType(Drawer), findsNothing);
  });
}
