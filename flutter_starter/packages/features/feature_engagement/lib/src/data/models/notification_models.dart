import 'package:feature_engagement/src/data/models/engagement_enums.dart';
import 'package:feature_engagement/src/domain/entities/notification.dart';
import 'package:json_annotation/json_annotation.dart';

part 'notification_models.g.dart';

@JsonSerializable(createToJson: false)
class UserNotificationModel {
  const UserNotificationModel({
    required this.id,
    this.type,
    this.title = '',
    this.content = '',
    this.relatedEntityType,
    this.relatedEntityId,
    this.read = false,
    this.createdAt,
  });

  factory UserNotificationModel.fromJson(Map<String, dynamic> json) =>
      _$UserNotificationModelFromJson(json);

  final int id;
  @JsonKey(unknownEnumValue: ApiNotificationType.unknown)
  final ApiNotificationType? type;
  final String title;
  final String content;
  final String? relatedEntityType;
  final int? relatedEntityId;
  final bool read;
  final String? createdAt;

  UserNotification toEntity() => UserNotification(
    id: id,
    type: mapNotificationType(type),
    title: title,
    content: content,
    relatedEntityType: relatedEntityType,
    relatedEntityId: relatedEntityId,
    read: read,
    createdAt: createdAt,
  );
}

@JsonSerializable(createToJson: false)
class UnreadCountModel {
  const UnreadCountModel({this.unreadCount = 0});

  factory UnreadCountModel.fromJson(Map<String, dynamic> json) =>
      _$UnreadCountModelFromJson(json);

  final int unreadCount;
}
