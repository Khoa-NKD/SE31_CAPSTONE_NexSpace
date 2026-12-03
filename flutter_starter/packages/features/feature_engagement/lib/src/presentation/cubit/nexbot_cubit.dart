import 'package:core/core.dart';
import 'package:feature_engagement/src/domain/entities/chatbot.dart';
import 'package:feature_engagement/src/domain/repositories/engagement_repository.dart';
import 'package:feature_engagement/src/presentation/cubit/nexbot_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NexBotCubit extends Cubit<NexBotState> {
  NexBotCubit(this._repository) : super(const NexBotState());

  final EngagementRepository _repository;

  static const defaultPrompts = <String>[
    'Quy trình đặt chỗ tại NexSpace diễn ra như thế nào?',
    'Chính sách huỷ đơn & hoàn tiền qua PayOS?',
    'Làm sao để checkin bằng mã QR trên app?',
  ];

  void initialize({int? workspaceId, String? currentPath}) {
    if (state.messages.isNotEmpty) return;
    emit(
      NexBotState(
        workspaceId: workspaceId,
        currentPath: currentPath,
        messages: const [
          NexBotChatEntry(
            id: 'welcome',
            isUser: false,
            content:
                'Xin chào! Mình là NexBot — trợ lý AI của NexSpace. Bạn cần hỗ trợ tìm không gian, đặt chỗ, thanh toán VietQR hay chính sách hoàn tiền?',
            suggestedQuestions: defaultPrompts,
          ),
        ],
      ),
    );
  }

  Future<void> ask(String rawMessage) async {
    final text = rawMessage.trim();
    if (text.isEmpty || state.isThinking) return;

    final userMsg = NexBotChatEntry(
      id: 'u-${DateTime.now().microsecondsSinceEpoch}',
      isUser: true,
      content: text,
    );
    final history = state.messages
        .where((m) => m.id != 'welcome')
        .map(
          (m) => NexBotHistoryItem(
            role: m.isUser ? 'user' : 'model',
            content: m.content,
          ),
        )
        .toList();

    emit(
      state.copyWith(
        messages: [...state.messages, userMsg],
        isThinking: true,
        errorMessage: null,
      ),
    );

    final res = await _repository.askNexBot(
      message: text,
      history: history,
      workspaceId: state.workspaceId,
      currentPath: state.currentPath,
    );
    if (isClosed) return;

    switch (res) {
      case Ok(:final value):
        final botMsg = NexBotChatEntry(
          id: 'b-${DateTime.now().microsecondsSinceEpoch}',
          isUser: false,
          content: value.reply,
          suggestedQuestions: value.suggestedQuestions,
          isFallback: value.isFallback,
        );
        emit(
          state.copyWith(
            isThinking: false,
            messages: [...state.messages, botMsg],
          ),
        );
      case Err(:final failure):
        emit(state.copyWith(isThinking: false, errorMessage: failure.message));
    }
  }

  void clearError() => emit(state.copyWith(errorMessage: null));
}
