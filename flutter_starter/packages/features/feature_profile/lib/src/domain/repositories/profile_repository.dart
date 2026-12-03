import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:feature_profile/src/domain/entities/customer_profile.dart';

abstract interface class ProfileRepository {
  Future<Result<CustomerProfile>> getProfile();

  Future<Result<CustomerProfile>> updateProfile({
    required String firstName,
    String? lastName,
    String? phone,
    String? birthDate,
    ProfileGender? gender,
    String? avatar,
  });

  Future<Result<CustomerProfile>> uploadAvatarBytes({
    required Uint8List bytes,
    required String fileName,
  });

  Future<Result<CustomerProfile>> updateAvatarUrl(String avatarUrl);

  Future<Result<CustomerProfile>> deleteAvatar();

  Future<Result<void>> changePassword({
    required String oldPassword,
    required String newPassword,
    required String confirmNewPassword,
  });

  Future<Result<void>> deleteAccount({
    required String password,
    String? reason,
  });
}
