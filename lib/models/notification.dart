class NotificationModele {
  final int id;
  final String title;
  final String message;
  final DateTime date;
  final bool isRead;

  NotificationModele({
    required this.id,
    required this.title,
    required this.message,
    required this.date,
    this.isRead = false,
  });

  factory NotificationModele.fromJson(jsonData) {
    return NotificationModele(
      id: jsonData['id'],
      title: jsonData['title'],
      message: jsonData['message'],
      date: DateTime.parse(jsonData['date']),
      isRead: jsonData['isRead'] ?? false,
    );
  }
}
