import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_auth/src/domain/entities/auth_session.dart';
import 'package:feature_auth/src/domain/repositories/auth_repository.dart';
import 'package:feature_auth/src/presentation/cubit/forgot_password_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/forgot_password_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late _MockAuthRepository repository;

  setUp(() => repository = _MockAuthRepository());

  blocTest<ForgotPasswordCubit, ForgotPasswordState>(
    '3-step forgot password flow succeeds from initiate → verify → complete',
    build: () {
      when(
        () => repository.initiateForgotPassword(
          contactInfo: 'u@nexspace.vn',
          turnstileToken: any(named: 'turnstileToken'),
        ),
      ).thenAnswer((_) async => const Ok(null));
      when(() => repository.verifyResetToken('otp-999')).thenAnswer(
        (_) async => const Ok(
          ResetTokenStatus(valid: true, message: 'OK', email: 'u@nexspace.vn'),
        ),
      );
      when(
        () => repository.completeForgotPassword(
          resetToken: 'otp-999',
          newPassword: 'newpassword1',
          confirmNewPassword: 'newpassword1',
        ),
      ).thenAnswer((_) async => const Ok(null));
      return ForgotPasswordCubit(repository);
    },
    act: (cubit) async {
      cubit.contactChanged('u@nexspace.vn');
      await cubit.initiatePressed();
      cubit.tokenChanged('otp-999');
      await cubit.verifyTokenPressed();
      cubit.newPasswordChanged('newpassword1');
      cubit.confirmPasswordChanged('newpassword1');
      await cubit.completePressed();
    },
    verify: (cubit) {
      expect(cubit.state.step, ForgotPasswordStep.completed);
      expect(cubit.state.status, ForgotPasswordStatus.ready);
      expect(cubit.state.errorMessage, isNull);
    },
  );
}
