import 'package:core/module.dart';
import 'package:feature_engagement/src/domain/entities/chat.dart';
import 'package:feature_engagement/src/domain/entities/notification.dart';

String notificationTypeLabel(NotificationType type) => switch (type) {
  NotificationType.booking => 'Đặt chỗ',
  NotificationType.payment => 'Thanh toán',
  NotificationType.refund => 'Hoàn tiền',
  NotificationType.organizerApplication => 'Đối tác',
  NotificationType.workspaceReview => 'Đánh giá',
  NotificationType.membership => 'Thành viên',
  NotificationType.promotion => 'Ưu đãi',
  NotificationType.system => 'Hệ thống',
  NotificationType.complaint => 'Khiếu nại',
};

String aiToneModeLabel(AiToneMode mode) => switch (mode) {
  AiToneMode.polite => 'Lịch sự hơn',
  AiToneMode.concise => 'Ngắn gọn hơn',
  AiToneMode.translateEn => 'Dịch sang Tiếng Anh',
  AiToneMode.translateVi => 'Dịch sang Tiếng Việt',
};

String? resolveNotificationRoute(UserNotification item) {
  final id = item.relatedEntityId;
  final entity = item.relatedEntityType?.toUpperCase() ?? '';
  if (item.type == NotificationType.refund || entity.contains('REFUND')) {
    return AppRoutes.myRefunds;
  }
  if (item.type == NotificationType.payment && id != null && id > 0) {
    return AppRoutes.paymentReceiptOf(id);
  }
  if (item.type == NotificationType.booking || entity.contains('BOOKING')) {
    if (id != null && id > 0) {
      return AppRoutes.bookingConfirmationOf(bookingId: id);
    }
    return AppRoutes.myBookings;
  }
  if (item.type == NotificationType.workspaceReview && id != null && id > 0) {
    return AppRoutes.workspaceDetailOf('$id');
  }
  return null;
}
