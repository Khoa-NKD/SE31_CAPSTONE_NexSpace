import 'package:core/core.dart';
import 'package:core/module.dart';
import 'package:feature_profile/src/domain/entities/customer_profile.dart';
import 'package:feature_profile/src/presentation/cubit/profile_cubit.dart';
import 'package:feature_profile/src/presentation/cubit/profile_state.dart';
import 'package:feature_profile/src/presentation/widgets/delete_account_dialog.dart';
import 'package:feature_profile/src/presentation/widgets/profile_avatar_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ui_kit/ui_kit.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ProfileCubit>()..loadProfile(),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listenWhen: (prev, curr) =>
          prev.errorMessage != curr.errorMessage ||
          prev.successMessage != curr.successMessage ||
          (!prev.accountDeleted && curr.accountDeleted),
      listener: (context, state) {
        if (state.accountDeleted) {
          context.go(AppRoutes.home);
          return;
        }
        final message = state.errorMessage ?? state.successMessage;
        if (message != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(message)));
          context.read<ProfileCubit>().clearMessages();
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Tài khoản của tôi'),
            actions: [
              IconButton(
                onPressed: () => context.push(AppRoutes.settings),
                icon: const Icon(Icons.settings_outlined),
                tooltip: 'Cài đặt',
              ),
            ],
          ),
          body: _ProfileBody(state: state),
        );
      },
    );
  }
}

class _ProfileBody extends StatelessWidget {
  const _ProfileBody({required this.state});

  final ProfileState state;

  @override
  Widget build(BuildContext context) {
    if (state.isLoading && state.profile == null) {
      return const LoadingView();
    }
    final profile = state.profile;
    if (profile == null) {
      return ErrorView(
        message: state.errorMessage ?? 'Không tải được hồ sơ cá nhân',
        onRetry: () => context.read<ProfileCubit>().loadProfile(),
      );
    }

    final cubit = context.read<ProfileCubit>();
    return RefreshIndicator(
      onRefresh: cubit.loadProfile,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ProfileAvatarBanner(
            profile: profile,
            isBusy: state.isSaving,
            onUploadBytes: (bytes, name) =>
                cubit.uploadAvatar(bytes: bytes, fileName: name),
            onUpdateUrl: cubit.updateAvatarUrl,
            onDeleteAvatar: cubit.deleteAvatar,
          ),
          const SizedBox(height: 16),
          _ProfileDetailsCard(profile: profile),
          const SizedBox(height: 16),
          _ProfileMenuCard(
            onEditProfile: () async {
              final updated = await context.push<bool>(AppRoutes.editProfile);
              if (updated == true && context.mounted) {
                await cubit.loadProfile();
              }
            },
            onDeleteAccount: () => _confirmDeleteAccount(context),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDeleteAccount(BuildContext context) async {
    final result = await showDialog<DeleteAccountResult>(
      context: context,
      builder: (_) => const DeleteAccountDialog(),
    );
    if (result == null || !context.mounted) return;
    await context.read<ProfileCubit>().deleteAccount(
      password: result.password,
      reason: result.reason,
    );
  }
}

class _ProfileDetailsCard extends StatelessWidget {
  const _ProfileDetailsCard({required this.profile});

  final CustomerProfile profile;

  @override
  Widget build(BuildContext context) {
    final genderText = switch (profile.gender) {
      ProfileGender.male => 'Nam',
      ProfileGender.female => 'Nữ',
      ProfileGender.other => 'Khác',
      null => 'Chưa cập nhật',
    };
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.badge_outlined),
            title: const Text('Tên đăng nhập'),
            subtitle: Text(profile.userName),
          ),
          ListTile(
            leading: const Icon(Icons.phone_outlined),
            title: const Text('Số điện thoại'),
            subtitle: Text(profile.phone ?? 'Chưa cập nhật'),
          ),
          ListTile(
            leading: const Icon(Icons.cake_outlined),
            title: const Text('Ngày sinh'),
            subtitle: Text(profile.birthDate ?? 'Chưa cập nhật'),
          ),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('Giới tính'),
            subtitle: Text(genderText),
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuCard extends StatelessWidget {
  const _ProfileMenuCard({
    required this.onEditProfile,
    required this.onDeleteAccount,
  });

  final VoidCallback onEditProfile;
  final VoidCallback onDeleteAccount;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.edit_outlined),
            title: const Text('Chỉnh sửa hồ sơ'),
            trailing: const Icon(Icons.chevron_right),
            onTap: onEditProfile,
          ),
          ListTile(
            leading: const Icon(Icons.tune_outlined),
            title: const Text('Sở thích không gian làm việc'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.preferences),
          ),
          ListTile(
            leading: const Icon(Icons.lock_reset_outlined),
            title: const Text('Đổi mật khẩu'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.changePassword),
          ),
          ListTile(
            leading: const Icon(Icons.confirmation_number_outlined),
            title: const Text('Đơn đặt chỗ của tôi'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.myBookings),
          ),
          ListTile(
            leading: const Icon(Icons.currency_exchange_outlined),
            title: const Text('Yêu cầu hoàn tiền'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.myRefunds),
          ),
          ListTile(
            leading: const Icon(Icons.receipt_long_outlined),
            title: const Text('Lịch sử thanh toán'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.paymentHistory),
          ),
          ListTile(
            leading: const Icon(Icons.forum_outlined),
            title: const Text('Hộp thư hỗ trợ đặt chỗ'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.chatInbox),
          ),
          ListTile(
            leading: const Icon(Icons.notifications_outlined),
            title: const Text('Thông báo'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.notifications),
          ),
          ListTile(
            leading: const Icon(Icons.smart_toy_outlined),
            title: const Text('Trợ lý AI NexBot'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.nexBot),
          ),
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: const Text('Cài đặt ứng dụng'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push(AppRoutes.settings),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.logout_outlined),
            title: const Text('Đăng xuất'),
            onTap: () => getIt<SessionLogoutHandler>().logout(),
          ),
          ListTile(
            leading: Icon(
              Icons.delete_forever_outlined,
              color: Theme.of(context).colorScheme.error,
            ),
            title: Text(
              'Xoá tài khoản',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            onTap: onDeleteAccount,
          ),
        ],
      ),
    );
  }
}
