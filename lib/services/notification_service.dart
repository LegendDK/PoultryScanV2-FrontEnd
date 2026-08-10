import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  NotificationService._();

  static final FlutterLocalNotificationsPlugin _notification =
      FlutterLocalNotificationsPlugin();

  static int _notificationId = 0;

  static Future<void> init() async {
    debugPrint("🚀 Inisialisasi NotificationService...");
    tz.initializeTimeZones();
    
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const initializationSettings = InitializationSettings(
      android: androidSettings,
    );

    try {
      await _notification.initialize(
        settings: initializationSettings,
        onDidReceiveNotificationResponse: (NotificationResponse details) {
          debugPrint("Tap notifikasi: ${details.payload}");
        },
      );
      
      await _createNotificationChannels();
      await scheduleDailyReminder();
      debugPrint("✅ NotificationService siap");
    } catch (e) {
      debugPrint("❌ Gagal inisialisasi notifikasi: $e");
    }
  }

  static Future<void> _createNotificationChannels() async {
    // 1. Main Channel
    const mainChannel = AndroidNotificationChannel(
      'poultryscan_main_channel',
      'Informasi Kesehatan',
      description: 'Notifikasi hasil scan dan informasi umum',
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
    );

    // 2. Alert Channel (for diseases)
    const alertChannel = AndroidNotificationChannel(
      'poultryscan_alert_channel',
      'Peringatan Bahaya',
      description: 'Peringatan ketika terdeteksi penyakit',
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
    );

    // 3. Reminder Channel
    const reminderChannel = AndroidNotificationChannel(
      'daily_reminder_channel',
      'Pengingat Rutin',
      description: 'Jadwal cek kesehatan harian',
      importance: Importance.high,
      playSound: true,
    );

    final androidPlugin = _notification
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    
    if (androidPlugin != null) {
      await androidPlugin.createNotificationChannel(mainChannel);
      await androidPlugin.createNotificationChannel(alertChannel);
      await androidPlugin.createNotificationChannel(reminderChannel);
    }
  }

  static Future<void> requestPermission() async {
    final status = await Permission.notification.request();
    debugPrint("Status izin notifikasi: $status");
  }

  static Future<void> _showRichNotification({
    required int id,
    required String title,
    required String body,
    String? channelId,
    Color? color,
    List<AndroidNotificationAction>? actions,
  }) async {
    debugPrint("🔔 Menampilkan notifikasi: $title");
    
    final androidDetails = AndroidNotificationDetails(
      channelId ?? 'poultryscan_main_channel',
      'PoultryScan',
      channelDescription: 'Informasi dan peringatan kesehatan unggas',
      importance: Importance.max,
      priority: Priority.high,
      color: color ?? const Color(0xff2E7D5A),
      styleInformation: BigTextStyleInformation(body, contentTitle: title),
      actions: actions,
      icon: '@mipmap/ic_launcher', // Explicitly set icon
    );

    try {
      await _notification.show(
        id: id,
        title: title,
        body: body,
        notificationDetails: NotificationDetails(android: androidDetails),
      );
      debugPrint("✅ Notifikasi terkirim");
    } catch (e) {
      debugPrint("❌ Gagal mengirim notifikasi: $e");
    }
  }

  static Future<void> scheduleDailyReminder() async {
    const androidDetails = AndroidNotificationDetails(
      'daily_reminder_channel',
      'Pengingat Rutin',
      importance: Importance.max,
      priority: Priority.high,
    );

    try {
      // FIXED: Corrected signature using NAMED arguments
      await _notification.zonedSchedule(
        id: 999, 
        title: "Waktunya Cek Kesehatan! 🐔",
        body: "Sudah jam 8 pagi, yuk lakukan scan kotoran rutin hari ini.",
        scheduledDate: _nextInstanceOfEightAM(),
        notificationDetails: NotificationDetails(android: androidDetails),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.time,
      );
    } catch (e) {
      debugPrint("Error scheduling: $e");
    }
  }

  static tz.TZDateTime _nextInstanceOfEightAM() {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledDate =
        tz.TZDateTime(tz.local, now.year, now.month, now.day, 8, 0, 0);
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }

  static Future<void> loginSuccess() async {
    await _showRichNotification(
      id: _notificationId++,
      title: "Selamat Datang! 👋",
      body: "Berhasil masuk ke akun PoultryScan. Pantau terus kesehatan Ayam Anda.",
    );
  }

  static Future<void> logout() async {
    await _showRichNotification(
      id: _notificationId++,
      title: "Sampai Jumpa 👋",
      body: "Anda telah keluar dari aplikasi secara aman.",
      color: Colors.orange,
    );
  }

  static Future<void> clearAllNotifications() async {
    debugPrint("🧹 Membersihkan semua notifikasi lokal...");
    await _notification.cancelAll();
  }

  static Future<void> scanSuccess({
    required String label,
    required double confidence,
  }) async {
    await _showRichNotification(
      id: _notificationId++,
      title: "Analisis Selesai ✅",
      body: "Hasil: $label\nTingkat Akurasi: ${confidence.toStringAsFixed(1)}%",
    );
  }

  static Future<void> diseaseDetected({
    required String disease,
  }) async {
    await _showRichNotification(
      id: _notificationId++,
      title: "Peringatan Penyakit ⚠️",
      body: "Terdeteksi indikasi $disease. Segera isolasi Ayam yang sakit.",
      channelId: 'poultryscan_alert_channel',
      color: const Color(0xffE25C5C),
    );
  }

  static Future<void> showInfoNotification({
    required String title,
    required String body,
  }) async {
    await _showRichNotification(
      id: _notificationId++,
      title: title,
      body: body,
    );
  }
}
