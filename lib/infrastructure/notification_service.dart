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

  final FlutterLocalNotificationsPlugin _plugin;

  Future<void> initialize() async {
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
  }

  Future<bool> requestPermission() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    return await android?.requestNotificationsPermission() ?? true;
  }

  Future<void> showStrategyChanges(List<String> messages) async {
    if (messages.isEmpty) return;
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
}
