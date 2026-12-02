import 'package:app/src/config/app_strings.dart';
import 'package:app/src/routes/app_router.dart';
import 'package:app/src/screens/home/widgets/story_tile.dart';
import 'package:app/src/widgets/error_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          StoriesBloc(repository: context.read<StoryRepository>())
            ..add(const StoriesRequested()),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.homeTitle)),
      body: BlocConsumer<StoriesBloc, StoriesState>(
        // Errors that happen while stories are already on screen (refresh or
        // next page) are shown as a snackbar instead of replacing the list.
        listenWhen: (previous, current) =>
            current.error != null &&
            current.stories.isNotEmpty &&
            previous.error != current.error,
        listener: (context, state) {
          final error = state.error;
          if (error == null) return;
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(AppStrings.forError(error))));
        },
        builder: (context, state) {
          final error = state.error;
          // Also show the list (with its "load more" footer) when page 1 was
          // filtered out entirely but more stories remain.
          final canLoadMore =
              state.status == StoriesStatus.success && !state.hasReachedEnd;
          if (state.stories.isNotEmpty || canLoadMore) {
            return _StoryList(state: state);
          }
          if (state.status == StoriesStatus.failure && error != null) {
            return ErrorView(
              message: AppStrings.forError(error),
              onRetry: () =>
                  context.read<StoriesBloc>().add(const StoriesRequested()),
            );
          }
          if (state.status == StoriesStatus.success) {
            return const Center(child: Text(AppStrings.noStories));
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}

class _StoryList extends StatelessWidget {
  const _StoryList({required this.state});

  static const _loadMoreThreshold = 600.0;

  final StoriesState state;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<StoriesBloc>();
    final now = DateTime.now();
    final stories = state.stories;

    return RefreshIndicator(
      onRefresh: () {
        bloc.add(const StoriesRequested());
        // Resolves once no request is running. orElse covers the bloc being
        // closed mid-refresh (screen disposed) so the future never throws.
        return bloc.stream.firstWhere(
          (s) => s.status != StoriesStatus.loading && !s.isLoadingMore,
          orElse: () => bloc.state,
        );
      },
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          // After a failed page, only the footer button retries; otherwise
          // every scroll event would fire a new request while offline.
          final nearEnd = notification.metrics.extentAfter < _loadMoreThreshold;
          if (nearEnd && bloc.state.error == null) {
            bloc.add(const StoriesNextPageRequested());
          }
          return false;
        },
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: stories.length + (state.hasReachedEnd ? 0 : 1),
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (context, index) {
            if (index == stories.length) {
              return _ListFooter(
                isLoading: state.isLoadingMore,
                onLoadMore: () => bloc.add(const StoriesNextPageRequested()),
              );
            }
            final story = stories[index];
            return StoryTile(
              rank: index + 1,
              story: story,
              now: now,
              onTap: () =>
                  Navigator.of(context)
                      .pushNamed(AppRoutes.story, arguments: story),
            );
          },
        ),
      ),
    );
  }
}

class _ListFooter extends StatelessWidget {
  const _ListFooter({required this.isLoading, required this.onLoadMore});

  final bool isLoading;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : OutlinedButton(
                onPressed: onLoadMore,
                child: const Text(AppStrings.loadMore),
              ),
      ),
    );
  }
}
