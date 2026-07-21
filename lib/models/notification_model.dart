class NotificationModel {
  final String title;
  final String message;
  final DateTime createdAt;
  final bool isRead;

  const NotificationModel({
    required this.title,
    required this.message,
    required this.createdAt,
    this.isRead = false,
  });
}
