import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_profile.freezed.dart';

enum ProfileGender { male, female, other }

enum ProfileRole { user, organizer, admin, unknown }

enum ProfileStatus { active, inactive, locked, deleted, unknown }

@freezed
abstract class CustomerProfile with _$CustomerProfile {
  const CustomerProfile._();

  const factory CustomerProfile({
    required int id,
    required String userName,
    required String email,
    String? firstName,
    String? lastName,
    String? fullName,
    String? phone,
    ProfileGender? gender,
    String? birthDate,
    String? avatar,
    @Default(ProfileRole.user) ProfileRole role,
    @Default(ProfileStatus.active) ProfileStatus status,
    @Default(false) bool verified,
    @Default(false) bool twoFactorEnabled,
    String? createdAt,
  }) = _CustomerProfile;

  String get displayName {
    final full = fullName?.trim();
    if (full != null && full.isNotEmpty) return full;
    final combined = '${firstName ?? ''} ${lastName ?? ''}'.trim();
    return combined.isEmpty ? userName : combined;
  }
}
