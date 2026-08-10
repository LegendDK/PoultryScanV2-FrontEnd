enum NotificationType { disease, tip, update, reminder, export }

class AppNotification {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final NotificationType type;
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.type,
    this.isRead = false,
  });
}
