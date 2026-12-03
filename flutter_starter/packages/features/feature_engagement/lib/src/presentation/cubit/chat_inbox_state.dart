import 'package:feature_engagement/src/domain/entities/chat.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_inbox_state.freezed.dart';

@freezed
abstract class ChatInboxState with _$ChatInboxState {
  const factory ChatInboxState({
    @Default([]) List<BookingConversation> items,
    @Default(1) int page,
    @Default(0) int totalElements,
    @Default(false) bool hasNext,
    @Default(true) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isSocketConnected,
    String? errorMessage,
  }) = _ChatInboxState;
}
