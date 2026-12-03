import 'dart:typed_data';

import 'package:feature_profile/src/domain/entities/customer_profile.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileAvatarBanner extends StatelessWidget {
  const ProfileAvatarBanner({
    super.key,
    required this.profile,
    required this.isBusy,
    required this.onUploadBytes,
    required this.onUpdateUrl,
    required this.onDeleteAvatar,
  });

  final CustomerProfile profile;
  final bool isBusy;
  final Future<void> Function(Uint8List bytes, String fileName) onUploadBytes;
  final Future<void> Function(String url) onUpdateUrl;
  final VoidCallback onDeleteAvatar;

  @override
  Widget build(BuildContext context) {
    final avatarUrl = profile.avatar;
    final hasAvatar = avatarUrl != null && avatarUrl.isNotEmpty;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _AvatarCircle(profile: profile, hasAvatar: hasAvatar),
            const SizedBox(height: 12),
            Text(
              profile.displayName,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              profile.email,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            _VerificationBadge(verified: profile.verified),
            const SizedBox(height: 16),
            _AvatarActionsRow(
              hasAvatar: hasAvatar,
              isBusy: isBusy,
              onPickImage: () => _pickAndUpload(context),
              onEnterUrl: () => _promptAvatarUrl(context),
              onDelete: onDeleteAvatar,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickAndUpload(BuildContext context) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1200,
      imageQuality: 85,
    );
    if (picked == null) return;
    final bytes = await picked.readAsBytes();
    await onUploadBytes(bytes, picked.name);
  }

  Future<void> _promptAvatarUrl(BuildContext context) async {
    final controller = TextEditingController(text: profile.avatar ?? '');
    final url = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cập nhật link ảnh đại diện'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Đường dẫn ảnh (https://...)',
            hintText: 'https://example.com/avatar.jpg',
          ),
          keyboardType: TextInputType.url,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Huỷ'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop(controller.text.trim()),
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (url != null && url.isNotEmpty) {
      await onUpdateUrl(url);
    }
  }
}

class _AvatarCircle extends StatelessWidget {
  const _AvatarCircle({required this.profile, required this.hasAvatar});

  final CustomerProfile profile;
  final bool hasAvatar;

  @override
  Widget build(BuildContext context) {
    final initial = profile.displayName.isNotEmpty
        ? profile.displayName.substring(0, 1).toUpperCase()
        : 'N';
    return CircleAvatar(
      radius: 42,
      backgroundImage: hasAvatar ? NetworkImage(profile.avatar!) : null,
      child: hasAvatar
          ? null
          : Text(initial, style: Theme.of(context).textTheme.headlineMedium),
    );
  }
}

class _VerificationBadge extends StatelessWidget {
  const _VerificationBadge({required this.verified});

  final bool verified;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(
        verified ? Icons.verified_outlined : Icons.pending_outlined,
        size: 18,
      ),
      label: Text(verified ? 'Email đã xác thực' : 'Chưa xác thực email'),
    );
  }
}

class _AvatarActionsRow extends StatelessWidget {
  const _AvatarActionsRow({
    required this.hasAvatar,
    required this.isBusy,
    required this.onPickImage,
    required this.onEnterUrl,
    required this.onDelete,
  });

  final bool hasAvatar;
  final bool isBusy;
  final VoidCallback onPickImage;
  final VoidCallback onEnterUrl;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        OutlinedButton.icon(
          onPressed: isBusy ? null : onPickImage,
          icon: const Icon(Icons.photo_library_outlined),
          label: const Text('Tải ảnh lên'),
        ),
        OutlinedButton.icon(
          onPressed: isBusy ? null : onEnterUrl,
          icon: const Icon(Icons.link),
          label: const Text('Dán URL'),
        ),
        if (hasAvatar)
          TextButton.icon(
            onPressed: isBusy ? null : onDelete,
            icon: const Icon(Icons.delete_outline),
            label: const Text('Gỡ ảnh'),
          ),
      ],
    );
  }
}
