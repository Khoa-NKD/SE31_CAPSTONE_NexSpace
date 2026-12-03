import 'package:core/core.dart';
import 'package:core/module.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = getIt<AppSettingsController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Cài đặt')),
      body: StreamBuilder<AppSettingsSnapshot>(
        initialData: controller.current,
        stream: controller.changes,
        builder: (context, snapshot) {
          final settings = snapshot.data ?? controller.current;
          return _SettingsList(settings: settings, controller: controller);
        },
      ),
    );
  }
}

class _SettingsList extends StatelessWidget {
  const _SettingsList({required this.settings, required this.controller});

  final AppSettingsSnapshot settings;
  final AppSettingsController controller;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Giao diện', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        SegmentedButton<AppThemePreference>(
          segments: const [
            ButtonSegment(
              value: AppThemePreference.system,
              label: Text('Hệ thống'),
            ),
            ButtonSegment(value: AppThemePreference.light, label: Text('Sáng')),
            ButtonSegment(value: AppThemePreference.dark, label: Text('Tối')),
          ],
          selected: {settings.theme},
          onSelectionChanged: (selected) => controller.setTheme(selected.first),
        ),
        const SizedBox(height: 24),
        Text('Ngôn ngữ', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        SegmentedButton<AppLocalePreference>(
          segments: const [
            ButtonSegment(
              value: AppLocalePreference.vi,
              label: Text('Tiếng Việt'),
            ),
            ButtonSegment(
              value: AppLocalePreference.en,
              label: Text('English'),
            ),
          ],
          selected: {settings.locale},
          onSelectionChanged: (selected) =>
              controller.setLocale(selected.first),
        ),
        const SizedBox(height: 24),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('Giới thiệu NexSpace'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.about),
              ),
              ListTile(
                leading: const Icon(Icons.privacy_tip_outlined),
                title: const Text('Chính sách bảo mật'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.privacyPolicy),
              ),
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: const Text('Điều khoản dịch vụ'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(AppRoutes.termsOfService),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
