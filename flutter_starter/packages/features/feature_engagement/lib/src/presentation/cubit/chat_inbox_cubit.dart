import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_engagement/src/data/remote/stomp_chat_client.dart';
import 'package:feature_engagement/src/domain/repositories/engagement_repository.dart';
import 'package:feature_engagement/src/presentation/cubit/chat_inbox_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatInboxCubit extends Cubit<ChatInboxState> {
  ChatInboxCubit(this._repository, this._socketClient, this._sessionReader)
    : super(const ChatInboxState());

  final EngagementRepository _repository;
  final StompChatClient _socketClient;
  final SessionReader _sessionReader;
  StreamSubscription<StompChatEvent>? _socketSub;

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    _connectSocket();
    final res = await _repository.getConversations(page: 1, size: 20);
    if (isClosed) return;
    switch (res) {
      case Ok(:final value):
        emit(
          state.copyWith(
            isLoading: false,
            items: value.items,
            page: value.page,
            totalElements: value.totalElements,
            hasNext: value.hasNext,
          ),
        );
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasNext) return;
    emit(state.copyWith(isLoadingMore: true, errorMessage: null));
    final res = await _repository.getConversations(
      page: state.page + 1,
      size: 20,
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

  void _connectSocket() {
    if (_socketSub != null) return;
    final userId = int.tryParse(_sessionReader.current.userId ?? '');
    if (userId == null) return;
    _socketSub = _socketClient.connect(userId: userId).listen((event) {
      if (isClosed) return;
      switch (event) {
        case StompConnectionChanged(:final isConnected):
          emit(state.copyWith(isSocketConnected: isConnected));
        case StompConversationUpdated(:final conversation):
          final others = state.items
              .where((c) => c.id != conversation.id)
              .toList();
          emit(state.copyWith(items: [conversation, ...others]));
        case StompMessageReceived() || StompReadReceiptReceived():
          break;
      }
    });
  }

  @override
  Future<void> close() async {
    await _socketSub?.cancel();
    return super.close();
  }
}
