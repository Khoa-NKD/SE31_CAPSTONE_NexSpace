import 'package:feature_engagement/src/domain/entities/chat.dart';
import 'package:feature_engagement/src/domain/entities/notification.dart';
import 'package:json_annotation/json_annotation.dart';

enum ApiNotificationType {
  @JsonValue('BOOKING')
  booking,
  @JsonValue('PAYMENT')
  payment,
  @JsonValue('REFUND')
  refund,
  @JsonValue('ORGANIZER_APPLICATION')
  organizerApplication,
  @JsonValue('WORKSPACE_REVIEW')
  workspaceReview,
  @JsonValue('MEMBERSHIP')
  membership,
  @JsonValue('PROMOTION')
  promotion,
  @JsonValue('SYSTEM')
  system,
  @JsonValue('COMPLAINT')
  complaint,
  unknown,
}

NotificationType mapNotificationType(ApiNotificationType? raw) => switch (raw) {
  ApiNotificationType.booking => NotificationType.booking,
  ApiNotificationType.payment => NotificationType.payment,
  ApiNotificationType.refund => NotificationType.refund,
  ApiNotificationType.organizerApplication =>
    NotificationType.organizerApplication,
  ApiNotificationType.workspaceReview => NotificationType.workspaceReview,
  ApiNotificationType.membership => NotificationType.membership,
  ApiNotificationType.promotion => NotificationType.promotion,
  ApiNotificationType.complaint => NotificationType.complaint,
  ApiNotificationType.system ||
  ApiNotificationType.unknown ||
  null => NotificationType.system,
};

String aiToneModeToWire(AiToneMode mode) => switch (mode) {
  AiToneMode.polite => 'POLITE',
  AiToneMode.concise => 'CONCISE',
  AiToneMode.translateEn => 'TRANSLATE_EN',
  AiToneMode.translateVi => 'TRANSLATE_VI',
};
