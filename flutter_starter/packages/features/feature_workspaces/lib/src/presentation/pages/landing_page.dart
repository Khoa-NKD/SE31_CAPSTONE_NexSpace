import 'package:core/core.dart';
import 'package:core/module.dart';
import 'package:feature_workspaces/src/domain/utils/preference_scoring.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorite_ids_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/landing_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/landing_state.dart';
import 'package:feature_workspaces/src/presentation/widgets/landing_hero_section.dart';
import 'package:feature_workspaces/src/presentation/widgets/workspace_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<LandingCubit>()..load()),
        BlocProvider.value(value: getIt<FavoriteIdsCubit>()),
      ],
      child: const _LandingView(),
    );
  }
}

class _LandingView extends StatelessWidget {
  const _LandingView();

  @override
  Widget build(BuildContext context) {
    final sessionReader = getIt<SessionReader>();
    return StreamBuilder<SessionSnapshot>(
      initialData: sessionReader.current,
      stream: sessionReader.changes,
      builder: (context, snapshot) {
        final session = snapshot.data ?? sessionReader.current;
        return Scaffold(
          appBar: _LandingAppBar(isAuthenticated: session.isAuthenticated),
          floatingActionButton: FloatingActionButton.small(
            onPressed: () => context.push(AppRoutes.nexBot),
            tooltip: 'Trợ lý AI NexBot',
            child: const Icon(Icons.smart_toy_outlined),
          ),
          body: BlocBuilder<LandingCubit, LandingState>(
            builder: (context, state) {
              if (state.isLoading && state.explore.isEmpty) {
                return const LoadingView();
              }
              if (state.errorMessage != null && state.explore.isEmpty) {
                return ErrorView(
                  message: state.errorMessage!,
                  onRetry: () => context.read<LandingCubit>().load(),
                );
              }
              return _LandingBody(state: state);
            },
          ),
        );
      },
    );
  }
}

class _LandingAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _LandingAppBar({required this.isAuthenticated});

  final bool isAuthenticated;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('NexSpace'),
      actions: [
        IconButton(
          onPressed: () => context.push(AppRoutes.notifications),
          icon: const Icon(Icons.notifications_outlined),
          tooltip: 'Thông báo',
        ),
        IconButton(
          onPressed: () => context.push(AppRoutes.myBookings),
          icon: const Icon(Icons.confirmation_number_outlined),
          tooltip: 'Đơn đặt chỗ',
        ),
        IconButton(
          onPressed: () => context.push(AppRoutes.favorites),
          icon: const Icon(Icons.favorite_outline),
          tooltip: 'Đã lưu',
        ),
        IconButton(
          onPressed: () => context.push(AppRoutes.savedSearches),
          icon: const Icon(Icons.bookmark_outline),
          tooltip: 'Tìm kiếm đã lưu',
        ),
        if (isAuthenticated)
          IconButton(
            onPressed: () => context.push(AppRoutes.profile),
            icon: const Icon(Icons.person_outline),
            tooltip: 'Tài khoản',
          )
        else
          TextButton(
            onPressed: () => context.push(AppRoutes.login),
            child: const Text('Đăng nhập'),
          ),
      ],
    );
  }
}

class _LandingBody extends StatelessWidget {
  const _LandingBody({required this.state});

  final LandingState state;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => context.read<LandingCubit>().load(),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          LandingHeroSection(state: state),
          const SizedBox(height: 16),
          const LandingCategoryStrip(),
          if (state.recommended.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              'Gợi ý theo sở thích của bạn',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            ...state.recommended.map(
              (ws) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: WorkspaceCard(
                  workspace: ws,
                  matchReasons: calculateWorkspacePreferenceScore(
                    ws,
                    state.preferences,
                  ).reasons,
                ),
              ),
            ),
          ],
          if (state.featured.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              'Không gian nổi bật',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            ...state.featured
                .take(5)
                .map(
                  (ws) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: WorkspaceCard(workspace: ws),
                  ),
                ),
          ],
          const SizedBox(height: 20),
          _SectionTitleWithSeeAll(
            title: 'Khám phá không gian',
            onSeeAll: () => context.push(AppRoutes.workspaces),
          ),
          const SizedBox(height: 10),
          ...state.explore
              .take(6)
              .map(
                (ws) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: WorkspaceCard(workspace: ws),
                ),
              ),
          const SizedBox(height: 12),
          const _HowItWorksCard(),
        ],
      ),
    );
  }
}

class _SectionTitleWithSeeAll extends StatelessWidget {
  const _SectionTitleWithSeeAll({required this.title, required this.onSeeAll});

  final String title;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        TextButton(onPressed: onSeeAll, child: const Text('Xem tất cả')),
      ],
    );
  }
}

class _HowItWorksCard extends StatelessWidget {
  const _HowItWorksCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Cách NexSpace hoạt động'),
            SizedBox(height: 8),
            Text('1. Tìm không gian & lọc theo nhu cầu hoặc bản đồ gần bạn.'),
            Text('2. Chọn ngày giờ, xem sơ đồ tầng và chọn đúng chỗ ngồi.'),
            Text('3. Thanh toán VietQR an toàn và check-in bằng mã QR.'),
          ],
        ),
      ),
    );
  }
}
