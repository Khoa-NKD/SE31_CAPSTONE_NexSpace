import 'package:feature_engagement/src/domain/entities/notification.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'notifications_state.freezed.dart';

@freezed
abstract class NotificationsState with _$NotificationsState {
  const factory NotificationsState({
    @Default([]) List<UserNotification> items,
    @Default(0) int unreadCount,
    @Default(false) bool unreadOnly,
    @Default(1) int page,
    @Default(0) int totalElements,
    @Default(false) bool hasNext,
    @Default(true) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isBusy,
    String? infoMessage,
    String? errorMessage,
  }) = _NotificationsState;
}
