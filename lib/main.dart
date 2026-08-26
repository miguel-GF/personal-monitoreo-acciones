import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/data/latest.dart' as timezone_data;

import 'application/providers.dart';
import 'infrastructure/background_tasks.dart';
import 'presentation/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  timezone_data.initializeTimeZones();
  runApp(const ProviderScope(child: MonitorApp()));
  unawaited(_initializeNotifications());
  unawaited(_initializeBackgroundWork());
}

Future<void> _initializeNotifications() async {
  try {
    await notificationService.initialize();
  } catch (error, stackTrace) {
    _reportStartupFailure('notificaciones', error, stackTrace);
  }
}

Future<void> _initializeBackgroundWork() async {
  try {
    await configureBackgroundWork();
  } catch (error, stackTrace) {
    _reportStartupFailure('trabajo en segundo plano', error, stackTrace);
  }
}

void _reportStartupFailure(
  String service,
  Object error,
  StackTrace stackTrace,
) {
  FlutterError.reportError(
    FlutterErrorDetails(
      exception: error,
      stack: stackTrace,
      library: 'inicio de la aplicación',
      context: ErrorDescription('al inicializar $service'),
    ),
  );
}
