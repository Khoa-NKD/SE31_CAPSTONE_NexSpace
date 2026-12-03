// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserNotificationModel _$UserNotificationModelFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('UserNotificationModel', json, ($checkedConvert) {
  final val = UserNotificationModel(
    id: $checkedConvert('id', (v) => (v as num).toInt()),
    type: $checkedConvert(
      'type',
      (v) => $enumDecodeNullable(
        _$ApiNotificationTypeEnumMap,
        v,
        unknownValue: ApiNotificationType.unknown,
      ),
    ),
    title: $checkedConvert('title', (v) => v as String? ?? ''),
    content: $checkedConvert('content', (v) => v as String? ?? ''),
    relatedEntityType: $checkedConvert(
      'relatedEntityType',
      (v) => v as String?,
    ),
    relatedEntityId: $checkedConvert(
      'relatedEntityId',
      (v) => (v as num?)?.toInt(),
    ),
    read: $checkedConvert('read', (v) => v as bool? ?? false),
    createdAt: $checkedConvert('createdAt', (v) => v as String?),
  );
  return val;
});

const _$ApiNotificationTypeEnumMap = {
  ApiNotificationType.booking: 'BOOKING',
  ApiNotificationType.payment: 'PAYMENT',
  ApiNotificationType.refund: 'REFUND',
  ApiNotificationType.organizerApplication: 'ORGANIZER_APPLICATION',
  ApiNotificationType.workspaceReview: 'WORKSPACE_REVIEW',
  ApiNotificationType.membership: 'MEMBERSHIP',
  ApiNotificationType.promotion: 'PROMOTION',
  ApiNotificationType.system: 'SYSTEM',
  ApiNotificationType.complaint: 'COMPLAINT',
  ApiNotificationType.unknown: 'unknown',
};

UnreadCountModel _$UnreadCountModelFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UnreadCountModel', json, ($checkedConvert) {
      final val = UnreadCountModel(
        unreadCount: $checkedConvert(
          'unreadCount',
          (v) => (v as num?)?.toInt() ?? 0,
        ),
      );
      return val;
    });
