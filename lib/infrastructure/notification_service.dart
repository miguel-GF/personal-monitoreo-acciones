import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  NotificationService({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  static const _channel = AndroidNotificationChannel(
    'strategy_changes',
    'Cambios de estrategia',
    description: 'Nuevas candidatas y riesgos importantes.',
    importance: Importance.defaultImportance,
  );
  static const _portfolioChannel = AndroidNotificationChannel(
    'portfolio_alerts',
    'Alertas de portafolio',
    description: 'Precios objetivo y niveles de invalidación configurados.',
    importance: Importance.defaultImportance,
  );

  final FlutterLocalNotificationsPlugin _plugin;
  Future<void>? _initializing;
  bool _initialized = false;

  Future<void> initialize() {
    if (_initialized) return Future<void>.value();
    return _initializing ??= _initializeOnce();
  }

  Future<void> _initializeOnce() async {
    try {
      await _initializePlugin();
      _initialized = true;
    } finally {
      _initializing = null;
    }
  }

  Future<void> _initializePlugin() async {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('notification_icon'),
      ),
    );
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    await android?.createNotificationChannel(_channel);
    await android?.createNotificationChannel(_portfolioChannel);
  }

  Future<bool> requestPermission() async {
    await initialize();
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    return await android?.requestNotificationsPermission() ?? true;
  }

  Future<void> showStrategyChanges(List<String> messages) async {
    if (messages.isEmpty) return;
    await initialize();
    final body = messages.length == 1
        ? messages.single
        : '${messages.length} cambios: ${messages.take(3).join(' · ')}';
    await _plugin.show(
      id: 1001,
      title: 'Cambios en tus candidatas',
      body: body,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'strategy_changes',
          'Cambios de estrategia',
          channelDescription: 'Nuevas candidatas y riesgos importantes.',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          icon: 'notification_icon',
        ),
      ),
    );
  }

  Future<void> showPortfolioAlerts(List<String> messages) async {
    if (messages.isEmpty) return;
    await initialize();
    final body = messages.length == 1
        ? messages.single
        : '${messages.length} alertas: ${messages.take(3).join(' · ')}';
    await _plugin.show(
      id: 1002,
      title: 'Alertas de tu portafolio',
      body: body,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'portfolio_alerts',
          'Alertas de portafolio',
          channelDescription:
              'Precios objetivo y niveles de invalidación configurados.',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          icon: 'notification_icon',
        ),
      ),
    );
  }
}
