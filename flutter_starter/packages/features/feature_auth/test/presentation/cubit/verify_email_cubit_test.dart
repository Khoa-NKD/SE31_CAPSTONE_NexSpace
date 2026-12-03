import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_auth/src/domain/repositories/auth_repository.dart';
import 'package:feature_auth/src/presentation/cubit/verify_email_cubit.dart';
import 'package:feature_auth/src/presentation/cubit/verify_email_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late _MockAuthRepository repository;

  setUp(() => repository = _MockAuthRepository());

  blocTest<VerifyEmailCubit, VerifyEmailState>(
    'verifyWithToken transitions verifyingToken → verified on success',
    build: () {
      when(
        () => repository.verifyEmailDirect('token-123'),
      ).thenAnswer((_) async => const Ok(null));
      return VerifyEmailCubit(repository);
    },
    act: (cubit) => cubit.verifyWithToken('token-123'),
    expect: () => const [
      VerifyEmailState(status: VerifyEmailStatus.verifyingToken),
      VerifyEmailState(
        status: VerifyEmailStatus.verified,
        infoMessage: 'Xác thực email thành công!',
      ),
    ],
  );

  blocTest<VerifyEmailCubit, VerifyEmailState>(
    'verifyWithToken emits failure on invalid token',
    build: () {
      when(
        () => repository.verifyEmailDirect('bad'),
      ).thenAnswer((_) async => const Err(ServerFailure('Token hết hạn')));
      return VerifyEmailCubit(repository);
    },
    act: (cubit) => cubit.verifyWithToken('bad'),
    expect: () => const [
      VerifyEmailState(status: VerifyEmailStatus.verifyingToken),
      VerifyEmailState(
        status: VerifyEmailStatus.failure,
        errorMessage: 'Token hết hạn',
      ),
    ],
  );
}
