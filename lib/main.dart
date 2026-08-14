import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'app.dart';
import 'services/camera_service.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize intl date formatting for Indonesian and English
  await initializeDateFormatting('id', null);
  await initializeDateFormatting('en', null);

  // Initialize core services
  await CameraService.init();
  await NotificationService.init();
  await NotificationService.requestPermission();

  runApp(const PoultryScanApp());
}
