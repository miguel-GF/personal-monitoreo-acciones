import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/data/latest.dart' as timezone_data;

import 'application/providers.dart';
import 'infrastructure/background_tasks.dart';
import 'presentation/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  timezone_data.initializeTimeZones();
  await notificationService.initialize();
  unawaited(configureBackgroundWork().catchError((Object _) {}));
  runApp(const ProviderScope(child: MonitorApp()));
}
