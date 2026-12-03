import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:dio/dio.dart';
import 'package:feature_profile/src/data/models/profile_requests.dart';
import 'package:feature_profile/src/data/models/profile_user_model.dart';
import 'package:feature_profile/src/data/remote/profile_api.dart';
import 'package:feature_profile/src/domain/entities/customer_profile.dart';
import 'package:feature_profile/src/domain/repositories/profile_repository.dart';
import 'package:network/network.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._api, this._sessionUpdater);

  static const int maxAvatarBytes = 5 * 1024 * 1024;

  final ProfileApi _api;
  final SessionUpdater _sessionUpdater;

  @override
  Future<Result<CustomerProfile>> getProfile() => guard(() async {
    final response = await _api.getProfile();
    return _syncAndMap(response.data);
  });

  @override
  Future<Result<CustomerProfile>> updateProfile({
    required String firstName,
    String? lastName,
    String? phone,
    String? birthDate,
    ProfileGender? gender,
    String? avatar,
  }) => guard(() async {
    final response = await _api.updateProfile(
      UpdateProfileRequest(
        firstName: firstName.trim(),
        lastName: _nullIfBlank(lastName),
        phone: _nullIfBlank(phone),
        birthDate: _nullIfBlank(birthDate),
        gender: switch (gender) {
          ProfileGender.male => 'MALE',
          ProfileGender.female => 'FEMALE',
          ProfileGender.other => 'OTHER',
          null => null,
        },
        avatar: avatar?.trim(),
      ),
    );
    return _syncAndMap(response.data);
  });

  @override
  Future<Result<CustomerProfile>> uploadAvatarBytes({
    required Uint8List bytes,
    required String fileName,
  }) async {
    if (bytes.isEmpty) {
      return const Err(ServerFailure('Tệp ảnh đại diện trống'));
    }
    if (bytes.length > maxAvatarBytes) {
      return const Err(
        ServerFailure('Ảnh đại diện vượt quá giới hạn tối đa 5MB'),
      );
    }
    final multipartFile = MultipartFile.fromBytes(
      bytes,
      filename: fileName,
      contentType: _mediaTypeFor(fileName),
    );
    return guard(() async {
      final response = await _api.uploadAvatar(multipartFile);
      return _syncAndMap(response.data);
    });
  }

  @override
  Future<Result<CustomerProfile>> updateAvatarUrl(String avatarUrl) =>
      guard(() async {
        final response = await _api.updateAvatarUrl(
          UpdateAvatarRequest(avatarUrl: avatarUrl.trim()),
        );
        return _syncAndMap(response.data);
      });

  @override
  Future<Result<CustomerProfile>> deleteAvatar() => guard(() async {
    final response = await _api.deleteAvatar();
    return _syncAndMap(response.data);
  });

  @override
  Future<Result<void>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmNewPassword,
  }) => guard(
    () => _api.changePassword(
      ChangePasswordRequest(
        oldPassword: oldPassword,
        newPassword: newPassword,
        confirmNewPassword: confirmNewPassword,
      ),
    ),
  );

  @override
  Future<Result<void>> deleteAccount({
    required String password,
    String? reason,
  }) => guard(() async {
    await _api.deleteAccount(
      DeleteAccountRequest(password: password, reason: _nullIfBlank(reason)),
    );
    await _sessionUpdater.clearSession();
  });

  CustomerProfile _syncAndMap(ProfileUserModel model) {
    final profile = model.toEntity();
    _sessionUpdater.syncUser(
      email: profile.email,
      fullName: profile.displayName,
      avatar: profile.avatar,
      role: switch (profile.role) {
        ProfileRole.user => 'USER',
        ProfileRole.organizer => 'ORGANIZER',
        ProfileRole.admin => 'ADMIN',
        ProfileRole.unknown => null,
      },
    );
    return profile;
  }

  String? _nullIfBlank(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  DioMediaType _mediaTypeFor(String fileName) {
    final lower = fileName.toLowerCase();
    if (lower.endsWith('.png')) return DioMediaType('image', 'png');
    if (lower.endsWith('.webp')) return DioMediaType('image', 'webp');
    if (lower.endsWith('.gif')) return DioMediaType('image', 'gif');
    return DioMediaType('image', 'jpeg');
  }
}
