import 'package:flutter/material.dart';
import '../models/app_notification.dart';

class NotificationProvider extends ChangeNotifier {

  final List<AppNotification> _notifications = [];

  List<AppNotification> get notifications =>
      List.unmodifiable(_notifications);

  int get unreadCount =>
      _notifications.where((e) => !e.isRead).length;

  void addNotification(AppNotification notification) {
    _notifications.insert(0, notification);
    notifyListeners();
  }

  void markAsRead(String id) {

    final index =
    _notifications.indexWhere((e) => e.id == id);

    if (index == -1) return;

    _notifications[index].isRead = true;

    notifyListeners();
  }

  void markAllAsRead() {

    for (final item in _notifications) {
      item.isRead = true;
    }

    notifyListeners();
  }

  void removeNotification(String id) {
    _notifications.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void clearAll() {
    _notifications.clear();
    notifyListeners();
  }
}