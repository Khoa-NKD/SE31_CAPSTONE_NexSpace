enum NotificationType {
  booking,
  payment,
  refund,
  organizerApplication,
  workspaceReview,
  membership,
  promotion,
  system,
  complaint,
}

class UserNotification {
  const UserNotification({
    required this.id,
    this.type = NotificationType.system,
    this.title = '',
    this.content = '',
    this.relatedEntityType,
    this.relatedEntityId,
    this.read = false,
    this.createdAt,
  });

  final int id;
  final NotificationType type;
  final String title;
  final String content;
  final String? relatedEntityType;
  final int? relatedEntityId;
  final bool read;
  final String? createdAt;

  UserNotification copyWith({bool? read}) => UserNotification(
    id: id,
    type: type,
    title: title,
    content: content,
    relatedEntityType: relatedEntityType,
    relatedEntityId: relatedEntityId,
    read: read ?? this.read,
    createdAt: createdAt,
  );
}
