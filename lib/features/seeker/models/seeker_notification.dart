
enum NotificationType {
  requestApproved,
  requestRejected,
  newFood,
  requestUpdate,
}

class SeekerNotification {
  const SeekerNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.date,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String message;
  final NotificationType type;
  final DateTime date;
  final bool isRead;

  SeekerNotification copyWith({bool? isRead}) {
    return SeekerNotification(
      id: id,
      title: title,
      message: message,
      type: type,
      date: date,
      isRead: isRead ?? this.isRead,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'message': message,
    'type': type.name,
    'date': date.toIso8601String(),
    'isRead': isRead,
  };

  factory SeekerNotification.fromMap(Map<String, dynamic> map) {
    return SeekerNotification(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      message: map['message'] ?? '',
      type: NotificationType.values.firstWhere(
            (value) => value.name == map['type'],
        orElse: () => NotificationType.requestUpdate,
      ),
      date: DateTime.tryParse(map['date'] ?? '') ?? DateTime.now(),
      isRead: map['isRead'] ?? false,
    );
  }
}
