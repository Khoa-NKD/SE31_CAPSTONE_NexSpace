import 'package:core/module.dart';
import 'package:feature_engagement/src/presentation/cubit/chat_inbox_cubit.dart';
import 'package:feature_engagement/src/presentation/cubit/chat_inbox_state.dart';
import 'package:feature_engagement/src/presentation/widgets/conversation_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class ChatInboxPage extends StatelessWidget {
  const ChatInboxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ChatInboxCubit>()..load(),
      child: const _ChatInboxView(),
    );
  }
}

class _ChatInboxView extends StatelessWidget {
  const _ChatInboxView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatInboxCubit, ChatInboxState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Hộp thư hỗ trợ đặt chỗ'),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Icon(
                  state.isSocketConnected ? Icons.wifi : Icons.wifi_off,
                  size: 18,
                  color: state.isSocketConnected
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.outline,
                ),
              ),
            ],
          ),
          body: _InboxBody(state: state),
        );
      },
    );
  }
}

class _InboxBody extends StatelessWidget {
  const _InboxBody({required this.state});

  final ChatInboxState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ChatInboxCubit>();
    if (state.isLoading && state.items.isEmpty) {
      return const LoadingView();
    }
    if (state.errorMessage != null && state.items.isEmpty) {
      return ErrorView(message: state.errorMessage!, onRetry: cubit.load);
    }
    if (state.items.isEmpty) {
      return EmptyView(
        message:
            'Chưa có cuộc hội thoại nào. Hãy mở một đơn đặt chỗ để nhắn tin với chủ không gian.',
        actionLabel: 'Xem đơn của tôi',
        onAction: () => context.push(AppRoutes.myBookings),
      );
    }

    return RefreshIndicator(
      onRefresh: cubit.load,
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: state.items.length + (state.hasNext ? 1 : 0),
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          if (index >= state.items.length) {
            return Center(
              child: OutlinedButton(
                onPressed: state.isLoadingMore ? null : cubit.loadMore,
                child: const Text('Tải thêm'),
              ),
            );
          }
          final conv = state.items[index];
          return ConversationTile(
            conversation: conv,
            onTap: () => context.push(
              AppRoutes.chatThreadOf(
                conversationId: conv.id,
                bookingId: conv.bookingId,
              ),
            ),
          );
        },
      ),
    );
  }
}
