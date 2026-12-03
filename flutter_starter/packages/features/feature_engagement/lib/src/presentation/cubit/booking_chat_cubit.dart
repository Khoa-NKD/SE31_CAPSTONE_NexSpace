import 'dart:async';

import 'package:core/core.dart';
import 'package:feature_engagement/src/data/remote/stomp_chat_client.dart';
import 'package:feature_engagement/src/domain/entities/chat.dart';
import 'package:feature_engagement/src/domain/repositories/engagement_repository.dart';
import 'package:feature_engagement/src/presentation/cubit/booking_chat_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookingChatCubit extends Cubit<BookingChatState> {
  BookingChatCubit(this._repository, this._socketClient, this._sessionReader)
    : super(const BookingChatState());

  final EngagementRepository _repository;
  final StompChatClient _socketClient;
  final SessionReader _sessionReader;
  StreamSubscription<StompChatEvent>? _socketSub;

  int? get currentUserId => int.tryParse(_sessionReader.current.userId ?? '');

  Future<void> initialize({int? conversationId, int? bookingId}) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final Result<BookingConversation> convRes;
    if (conversationId != null && conversationId > 0) {
      convRes = await _repository.getConversationById(conversationId);
    } else if (bookingId != null && bookingId > 0) {
      convRes = await _repository.getOrCreateConversation(bookingId);
    } else {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Thiếu mã đơn đặt chỗ hoặc cuộc hội thoại.',
        ),
      );
      return;
    }
    if (isClosed) return;

    switch (convRes) {
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
      case Ok(:final value):
        emit(state.copyWith(conversation: value));
        await _loadMessages(value.id);
        _subscribeSocket(value.id);
        unawaited(_repository.markConversationRead(value.id));
    }
  }

  Future<void> _loadMessages(int conversationId) async {
    final res = await _repository.getMessages(
      conversationId,
      page: 1,
      size: 50,
    );
    if (isClosed) return;
    switch (res) {
      case Ok(:final value):
        emit(state.copyWith(isLoading: false, messages: value.items));
      case Err(:final failure):
        emit(state.copyWith(isLoading: false, errorMessage: failure.message));
    }
  }

  Future<bool> sendMessage(String rawText) async {
    final conv = state.conversation;
    final text = rawText.trim();
    if (conv == null || text.isEmpty || state.isSending) return false;

    emit(state.copyWith(isSending: true, errorMessage: null));
    final res = await _repository.sendMessage(
      conversationId: conv.id,
      content: text,
    );
    if (isClosed) return false;

    switch (res) {
      case Ok(:final value):
        final exists = state.messages.any((m) => m.id == value.id);
        emit(
          state.copyWith(
            isSending: false,
            messages: exists ? state.messages : [value, ...state.messages],
            smartReplies: const [],
          ),
        );
        return true;
      case Err(:final failure):
        emit(state.copyWith(isSending: false, errorMessage: failure.message));
        return false;
    }
  }

  Future<void> loadSmartReplies() async {
    final conv = state.conversation;
    if (conv == null || state.isLoadingAi) return;
    emit(state.copyWith(isLoadingAi: true, errorMessage: null));
    final res = await _repository.generateSmartReplies(conv.id);
    if (isClosed) return;
    switch (res) {
      case Ok(:final value):
        emit(
          state.copyWith(isLoadingAi: false, smartReplies: value.suggestions),
        );
      case Err(:final failure):
        emit(state.copyWith(isLoadingAi: false, errorMessage: failure.message));
    }
  }

  Future<void> adjustDraftTone(String text, AiToneMode mode) async {
    final conv = state.conversation;
    if (conv == null || text.trim().isEmpty || state.isLoadingAi) return;
    emit(state.copyWith(isLoadingAi: true, errorMessage: null));
    final res = await _repository.adjustTone(
      conversationId: conv.id,
      text: text.trim(),
      mode: mode,
    );
    if (isClosed) return;
    switch (res) {
      case Ok(:final value):
        emit(
          state.copyWith(isLoadingAi: false, adjustedDraft: value.adjustedText),
        );
      case Err(:final failure):
        emit(state.copyWith(isLoadingAi: false, errorMessage: failure.message));
    }
  }

  void clearAdjustedDraft() => emit(state.copyWith(adjustedDraft: null));

  void clearMessages() =>
      emit(state.copyWith(errorMessage: null, infoMessage: null));

  void _subscribeSocket(int conversationId) {
    unawaited(_socketSub?.cancel());
    _socketSub = _socketClient
        .connect(conversationId: conversationId, userId: currentUserId)
        .listen((event) {
          if (isClosed) return;
          switch (event) {
            case StompConnectionChanged(:final isConnected):
              emit(state.copyWith(isSocketConnected: isConnected));
            case StompMessageReceived(:final message):
              if (message.conversationId == conversationId &&
                  !state.messages.any((m) => m.id == message.id)) {
                emit(state.copyWith(messages: [message, ...state.messages]));
                if (message.senderId != currentUserId) {
                  unawaited(_repository.markConversationRead(conversationId));
                }
              }
            case StompReadReceiptReceived():
              emit(
                state.copyWith(
                  messages: state.messages
                      .map((m) => m.copyWith(isRead: true))
                      .toList(),
                ),
              );
            case StompConversationUpdated():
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
