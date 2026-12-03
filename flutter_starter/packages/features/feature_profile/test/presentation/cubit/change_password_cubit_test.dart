import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_profile/src/domain/repositories/profile_repository.dart';
import 'package:feature_profile/src/presentation/cubit/change_password_cubit.dart';
import 'package:feature_profile/src/presentation/cubit/change_password_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockProfileRepository extends Mock implements ProfileRepository {}

void main() {
  late _MockProfileRepository repository;

  setUp(() => repository = _MockProfileRepository());

  blocTest<ChangePasswordCubit, ChangePasswordState>(
    'submit rejects mismatched confirmation password locally',
    build: () => ChangePasswordCubit(repository),
    act: (cubit) => cubit.submit(
      oldPassword: 'oldpassword',
      newPassword: 'newpassword1',
      confirmNewPassword: 'differentpassword',
    ),
    expect: () => const [
      ChangePasswordState(errorMessage: 'Mật khẩu xác nhận không khớp'),
    ],
  );

  blocTest<ChangePasswordCubit, ChangePasswordState>(
    'submit succeeds and sets isSuccess=true',
    build: () {
      when(
        () => repository.changePassword(
          oldPassword: 'oldpassword',
          newPassword: 'newpassword1',
          confirmNewPassword: 'newpassword1',
        ),
      ).thenAnswer((_) async => const Ok(null));
      return ChangePasswordCubit(repository);
    },
    act: (cubit) => cubit.submit(
      oldPassword: 'oldpassword',
      newPassword: 'newpassword1',
      confirmNewPassword: 'newpassword1',
    ),
    expect: () => const [
      ChangePasswordState(isSubmitting: true),
      ChangePasswordState(isSubmitting: false, isSuccess: true),
    ],
  );
}
