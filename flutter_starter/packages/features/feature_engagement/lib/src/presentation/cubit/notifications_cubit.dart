import 'package:core/core.dart';
import 'package:feature_engagement/src/domain/repositories/engagement_repository.dart';
import 'package:feature_engagement/src/presentation/cubit/notifications_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this._repository) : super(const NotificationsState());

  final EngagementRepository _repository;

  Future<void> load({bool? unreadOnly}) async {
    final filter = unreadOnly ?? state.unreadOnly;
    emit(
      state.copyWith(unreadOnly: filter, isLoading: true, errorMessage: null),
    );
    final results = await Future.wait([
      _repository.getNotifications(
        unreadOnly: filter ? true : null,
        page: 1,
        size: 15,
      ),
      _repository.getUnreadNotificationCount(),
    ]);
    if (isClosed) return;

    final listRes = results[0] as Result<NotificationPage>;
    final countRes = results[1] as Result<int>;
    final count = countRes is Ok<int> ? countRes.value : state.unreadCount;

    switch (listRes) {
      case Ok(:final value):
        emit(
          state.copyWith(
            isLoading: false,
            items: value.items,
            unreadCount: count,
            page: value.page,
            totalElements: value.totalElements,
            hasNext: value.hasNext,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(
            isLoading: false,
            unreadCount: count,
            errorMessage: failure.message,
          ),
        );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasNext) return;
    emit(state.copyWith(isLoadingMore: true, errorMessage: null));
    final res = await _repository.getNotifications(
      unreadOnly: state.unreadOnly ? true : null,
      page: state.page + 1,
      size: 15,
    );
    if (isClosed) return;
    switch (res) {
      case Ok(:final value):
        emit(
          state.copyWith(
            isLoadingMore: false,
            items: [...state.items, ...value.items],
            page: value.page,
            totalElements: value.totalElements,
            hasNext: value.hasNext,
          ),
        );
      case Err(:final failure):
        emit(
          state.copyWith(isLoadingMore: false, errorMessage: failure.message),
        );
    }
  }

  Future<void> markAsRead(int id) async {
    final res = await _repository.markNotificationRead(id);
    if (isClosed) return;
    if (res is Ok<void>) {
      var changed = false;
      final updated = state.items
          .map((n) {
            if (n.id == id && !n.read) {
              changed = true;
              return n.copyWith(read: true);
            }
            return n;
          })
          .where((n) => !state.unreadOnly || !n.read)
          .toList();
      emit(
        state.copyWith(
          items: updated,
          unreadCount: changed && state.unreadCount > 0
              ? state.unreadCount - 1
              : state.unreadCount,
        ),
      );
    }
  }

  Future<void> markAllAsRead() async {
    emit(state.copyWith(isBusy: true, errorMessage: null));
    final res = await _repository.markAllNotificationsRead();
    if (isClosed) return;
    switch (res) {
      case Ok():
        final updated = state.unreadOnly
            ? <Never>[]
            : state.items.map((n) => n.copyWith(read: true)).toList();
        emit(
          state.copyWith(
            isBusy: false,
            items: state.unreadOnly ? const [] : updated,
            unreadCount: 0,
            infoMessage: 'Đã đánh dấu tất cả thông báo là đã đọc.',
          ),
        );
      case Err(:final failure):
        emit(state.copyWith(isBusy: false, errorMessage: failure.message));
    }
  }

  Future<void> seedDemo() async {
    emit(state.copyWith(isBusy: true, errorMessage: null));
    final res = await _repository.seedDemoNotifications();
    if (isClosed) return;
    emit(state.copyWith(isBusy: false));
    if (res is Ok<void>) {
      await load();
    } else if (res case Err(:final failure)) {
      emit(state.copyWith(errorMessage: failure.message));
    }
  }

  void clearMessages() =>
      emit(state.copyWith(errorMessage: null, infoMessage: null));
}
