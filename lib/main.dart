import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'app.dart';
import 'services/camera_service.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize intl date formatting for Indonesian and English
  await initializeDateFormatting('id', null);
  await initializeDateFormatting('en', null);

  // Initialize core services
  await CameraService.init();
  await NotificationService.init();
  await NotificationService.requestPermission();

  runApp(const PoultryScanApp());
}
