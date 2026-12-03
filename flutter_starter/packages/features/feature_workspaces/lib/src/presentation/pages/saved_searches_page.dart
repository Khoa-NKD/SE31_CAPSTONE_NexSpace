import 'package:core/module.dart';
import 'package:feature_workspaces/src/presentation/cubit/saved_searches_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/saved_searches_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class SavedSearchesPage extends StatelessWidget {
  const SavedSearchesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SavedSearchesCubit>()..load(),
      child: const _SavedSearchesView(),
    );
  }
}

class _SavedSearchesView extends StatelessWidget {
  const _SavedSearchesView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bộ lọc tìm kiếm đã lưu')),
      body: BlocBuilder<SavedSearchesCubit, SavedSearchesState>(
        builder: (context, state) {
          if (state.isLoading && state.items.isEmpty) {
            return const LoadingView();
          }
          if (state.errorMessage != null && state.items.isEmpty) {
            return ErrorView(
              message: state.errorMessage!,
              onRetry: () => context.read<SavedSearchesCubit>().load(),
            );
          }
          if (state.items.isEmpty) {
            return const EmptyView(
              message: 'Chưa có bộ lọc tìm kiếm nào được lưu.',
            );
          }
          return RefreshIndicator(
            onRefresh: () => context.read<SavedSearchesCubit>().load(),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final item = state.items[index];
                final c = item.criteria;
                final summary = [
                  if (c.search != null && c.search!.isNotEmpty) c.search!,
                  if (c.district != null && c.district!.isNotEmpty) c.district!,
                  if (c.city != null && c.city!.isNotEmpty) c.city!,
                  if (c.category != null && c.category!.isNotEmpty) c.category!,
                ].join(' • ');
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.bookmark_outline),
                    title: Text(item.name),
                    subtitle: Text(
                      summary.isEmpty ? 'Bộ lọc tuỳ chỉnh' : summary,
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () =>
                          context.read<SavedSearchesCubit>().delete(item.id),
                    ),
                    onTap: () => context.push(
                      AppRoutes.workspacesWithQuery(
                        search: c.search,
                        category: c.category,
                        city: c.city,
                        district: c.district,
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
