import 'package:core/module.dart';
import 'package:feature_engagement/src/presentation/cubit/booking_chat_cubit.dart';
import 'package:feature_engagement/src/presentation/cubit/booking_chat_state.dart';
import 'package:feature_engagement/src/presentation/widgets/chat_composer_bar.dart';
import 'package:feature_engagement/src/presentation/widgets/chat_message_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ui_kit/ui_kit.dart';

class BookingChatPage extends StatelessWidget {
  const BookingChatPage({super.key, this.conversationId, this.bookingId});

  final int? conversationId;
  final int? bookingId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<BookingChatCubit>()
            ..initialize(conversationId: conversationId, bookingId: bookingId),
      child: _BookingChatView(
        conversationId: conversationId,
        bookingId: bookingId,
      ),
    );
  }
}

class _BookingChatView extends StatefulWidget {
  const _BookingChatView({this.conversationId, this.bookingId});

  final int? conversationId;
  final int? bookingId;

  @override
  State<_BookingChatView> createState() => _BookingChatViewState();
}

class _BookingChatViewState extends State<_BookingChatView> {
  final _inputController = TextEditingController();

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BookingChatCubit, BookingChatState>(
      listenWhen: (prev, curr) =>
          prev.adjustedDraft != curr.adjustedDraft ||
          prev.errorMessage != curr.errorMessage ||
          prev.infoMessage != curr.infoMessage,
      listener: (context, state) {
        final cubit = context.read<BookingChatCubit>();
        if (state.adjustedDraft != null) {
          _inputController.text = state.adjustedDraft!;
          cubit.clearAdjustedDraft();
        }
        final msg = state.errorMessage ?? state.infoMessage;
        if (msg != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(msg)));
          cubit.clearMessages();
        }
      },
      builder: (context, state) {
        final cubit = context.read<BookingChatCubit>();
        final conv = state.conversation;
        return Scaffold(
          appBar: AppBar(
            title: Text(
              conv?.workspaceName ??
                  (conv?.bookingCode != null
                      ? 'Hỗ trợ #${conv!.bookingCode}'
                      : 'Nhắn tin hỗ trợ'),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Icon(
                  state.isSocketConnected
                      ? Icons.circle
                      : Icons.circle_outlined,
                  size: 12,
                  color: state.isSocketConnected
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.outline,
                ),
              ),
            ],
          ),
          body: Column(
            children: [
              Expanded(
                child: _ChatMessageList(
                  state: state,
                  currentUserId: cubit.currentUserId,
                  onRetry: () => cubit.initialize(
                    conversationId: widget.conversationId,
                    bookingId: widget.bookingId,
                  ),
                ),
              ),
              ChatComposerBar(
                controller: _inputController,
                smartReplies: state.smartReplies,
                isSending: state.isSending,
                isLoadingAi: state.isLoadingAi,
                onSend: () async {
                  final ok = await cubit.sendMessage(_inputController.text);
                  if (ok) _inputController.clear();
                },
                onTapSmartReply: (reply) => _inputController.text = reply,
                onRequestSmartReplies: cubit.loadSmartReplies,
                onAdjustTone: (mode) =>
                    cubit.adjustDraftTone(_inputController.text, mode),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ChatMessageList extends StatelessWidget {
  const _ChatMessageList({
    required this.state,
    required this.currentUserId,
    required this.onRetry,
  });

  final BookingChatState state;
  final int? currentUserId;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (state.isLoading && state.messages.isEmpty) {
      return const LoadingView();
    }
    if (state.errorMessage != null && state.conversation == null) {
      return ErrorView(message: state.errorMessage!, onRetry: onRetry);
    }
    if (state.messages.isEmpty) {
      return const EmptyView(
        message: 'Bắt đầu cuộc trò chuyện với chủ không gian.',
      );
    }
    return ListView.builder(
      reverse: true,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: state.messages.length,
      itemBuilder: (context, index) {
        final msg = state.messages[index];
        final isMine =
            (currentUserId != null && msg.senderId == currentUserId) ||
            msg.senderRole?.toUpperCase() == 'CUSTOMER';
        return ChatMessageBubble(message: msg, isMine: isMine);
      },
    );
  }
}
