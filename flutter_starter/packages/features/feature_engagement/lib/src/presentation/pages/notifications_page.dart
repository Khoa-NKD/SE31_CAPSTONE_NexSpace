import 'package:core/module.dart';
import 'package:feature_engagement/src/domain/utils/engagement_helpers.dart';
import 'package:feature_engagement/src/presentation/cubit/notifications_cubit.dart';
import 'package:feature_engagement/src/presentation/cubit/notifications_state.dart';
import 'package:feature_engagement/src/presentation/widgets/notification_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<NotificationsCubit>()..load(),
      child: const _NotificationsView(),
    );
  }
}

class _NotificationsView extends StatelessWidget {
  const _NotificationsView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NotificationsCubit, NotificationsState>(
      listenWhen: (prev, curr) =>
          prev.infoMessage != curr.infoMessage ||
          prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        final msg = state.errorMessage ?? state.infoMessage;
        if (msg != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(msg)));
          context.read<NotificationsCubit>().clearMessages();
        }
      },
      builder: (context, state) {
        final cubit = context.read<NotificationsCubit>();
        return Scaffold(
          appBar: AppBar(
            title: Text(
              state.unreadCount > 0
                  ? 'Thông báo (${state.unreadCount})'
                  : 'Thông báo',
            ),
            actions: [
              if (state.unreadCount > 0)
                TextButton(
                  onPressed: state.isBusy ? null : cubit.markAllAsRead,
                  child: const Text('Đọc tất cả'),
                ),
            ],
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    ChoiceChip(
                      label: const Text('Tất cả'),
                      selected: !state.unreadOnly,
                      onSelected: (_) => cubit.load(unreadOnly: false),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text('Chưa đọc (${state.unreadCount})'),
                      selected: state.unreadOnly,
                      onSelected: (_) => cubit.load(unreadOnly: true),
                    ),
                  ],
                ),
              ),
              Expanded(child: _NotificationsBody(state: state)),
            ],
          ),
        );
      },
    );
  }
}

class _NotificationsBody extends StatelessWidget {
  const _NotificationsBody({required this.state});

  final NotificationsState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NotificationsCubit>();
    if (state.isLoading && state.items.isEmpty) {
      return const LoadingView();
    }
    if (state.errorMessage != null && state.items.isEmpty) {
      return ErrorView(message: state.errorMessage!, onRetry: cubit.load);
    }
    if (state.items.isEmpty) {
      return EmptyView(
        message: 'Chưa có thông báo nào.',
        actionLabel: 'Làm mới',
        onAction: cubit.load,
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
                child: Text('Tải thêm (${state.items.length})'),
              ),
            );
          }
          final item = state.items[index];
          return NotificationTile(
            item: item,
            onTap: () {
              cubit.markAsRead(item.id);
              final route = resolveNotificationRoute(item);
              if (route != null) {
                context.push(route);
              }
            },
          );
        },
      ),
    );
  }
}
