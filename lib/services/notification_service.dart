import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

class NotificationService {
  NotificationService._();

  static final FlutterLocalNotificationsPlugin _notification =
  FlutterLocalNotificationsPlugin();

  static int _notificationId = 0;

  static Future<void> init() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const initializationSettings = InitializationSettings(
      android: androidSettings,
    );

    await _notification.initialize(
      settings: initializationSettings,
    );
  }

  static Future<void> requestPermission() async {
    await Permission.notification.request();
  }

  static Future<void> show({
    required String title,
    required String body,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'poultryscan_channel',
      'PoultryScan Notification',
      channelDescription: 'General Notification',
      importance: Importance.max,
      priority: Priority.high,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await _notification.show(
      id: _notificationId++,
      title: title,
      body: body,
      notificationDetails: notificationDetails,
    );
  }

  static Future<void> loginSuccess() async {
    await show(
      title: "Welcome 👋",
      body: "Login successful.",
    );
  }

  static Future<void> logout() async {
    await show(
      title: "Good Bye 👋",
      body: "You have logged out.",
    );
  }

  static Future<void> deleteHistory() async {
    await show(
      title: "History Deleted 🗑",
      body: "All history has been deleted.",
    );
  }

  static Future<void> scanSuccess({
    required String label,
    required double confidence,
  }) async {
    await show(
      title: "Scan Completed ✅",
      body:
      "$label\nConfidence ${confidence.toStringAsFixed(1)}%",
    );
  }

  static Future<void> diseaseDetected({
    required String disease,
  }) async {
    await show(
      title: "Disease Detected ⚠️",
      body: disease,
    );
  }
}