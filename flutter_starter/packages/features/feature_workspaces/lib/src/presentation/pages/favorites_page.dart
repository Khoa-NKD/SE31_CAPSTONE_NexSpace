import 'package:core/module.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorite_ids_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorites_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorites_state.dart';
import 'package:feature_workspaces/src/presentation/widgets/workspace_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<FavoritesCubit>()..load()),
        BlocProvider.value(value: getIt<FavoriteIdsCubit>()),
      ],
      child: const _FavoritesView(),
    );
  }
}

class _FavoritesView extends StatelessWidget {
  const _FavoritesView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Không gian đã lưu')),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state.isLoading && state.items.isEmpty) {
            return const LoadingView();
          }
          if (state.errorMessage != null && state.items.isEmpty) {
            return ErrorView(
              message: state.errorMessage!,
              onRetry: () => context.read<FavoritesCubit>().load(),
            );
          }
          if (state.items.isEmpty) {
            return EmptyView(
              message: 'Bạn chưa lưu không gian làm việc yêu thích nào.',
              actionLabel: 'Khám phá ngay',
              onAction: () => context.push(AppRoutes.workspaces),
            );
          }
          return RefreshIndicator(
            onRefresh: () async {
              await Future.wait([
                context.read<FavoritesCubit>().load(),
                context.read<FavoriteIdsCubit>().loadFavoriteIds(),
              ]);
            },
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) =>
                  WorkspaceCard(workspace: state.items[index]),
            ),
          );
        },
      ),
    );
  }
}
