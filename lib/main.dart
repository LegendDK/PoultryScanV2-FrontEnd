// import 'package:flutter/material.dart';
// import 'app.dart';
//
// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(const PoultryScanApp());
// }

// import 'package:flutter/widgets.dart';
// import 'package:poultryscan/core/services/camera_service.dart';
//
// import 'app.dart';
//
// Future<void> main() async {
//
//   WidgetsFlutterBinding.ensureInitialized();
//
//   await CameraService.init();
//
//   runApp(const PoultryScanApp());
//
// }

import 'package:flutter/material.dart';

import 'app.dart';
import 'services/camera_service.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await CameraService.init();

  await NotificationService.init();
  await NotificationService.requestPermission();

  runApp(
    const PoultryScanApp(),
  );
}
