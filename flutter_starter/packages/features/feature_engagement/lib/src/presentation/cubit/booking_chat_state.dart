import 'package:feature_engagement/src/domain/entities/chat.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'booking_chat_state.freezed.dart';

@freezed
abstract class BookingChatState with _$BookingChatState {
  const factory BookingChatState({
    BookingConversation? conversation,
    @Default([]) List<BookingChatMessage> messages,
    @Default([]) List<String> smartReplies,
    @Default(true) bool isLoading,
    @Default(false) bool isSending,
    @Default(false) bool isLoadingAi,
    @Default(false) bool isSocketConnected,
    String? adjustedDraft,
    String? infoMessage,
    String? errorMessage,
  }) = _BookingChatState;
}
