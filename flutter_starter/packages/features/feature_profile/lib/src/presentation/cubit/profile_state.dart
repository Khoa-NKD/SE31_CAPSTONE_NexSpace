import 'package:feature_profile/src/domain/entities/customer_profile.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_state.freezed.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    CustomerProfile? profile,
    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isDeletingAccount,
    @Default(false) bool accountDeleted,
    String? successMessage,
    String? errorMessage,
  }) = _ProfileState;
}
