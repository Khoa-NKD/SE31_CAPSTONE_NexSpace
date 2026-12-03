import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_profile/src/domain/entities/customer_profile.dart';
import 'package:feature_profile/src/domain/repositories/profile_repository.dart';
import 'package:feature_profile/src/presentation/cubit/profile_cubit.dart';
import 'package:feature_profile/src/presentation/cubit/profile_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockProfileRepository extends Mock implements ProfileRepository {}

void main() {
  late _MockProfileRepository repository;

  const profile = CustomerProfile(
    id: 1,
    userName: 'nexuser',
    email: 'nex@nexspace.vn',
    firstName: 'Nguyễn',
    lastName: 'An',
    fullName: 'Nguyễn An',
    verified: true,
  );

  setUp(() => repository = _MockProfileRepository());

  blocTest<ProfileCubit, ProfileState>(
    'loadProfile emits loading then loaded profile',
    build: () {
      when(
        () => repository.getProfile(),
      ).thenAnswer((_) async => const Ok(profile));
      return ProfileCubit(repository);
    },
    act: (cubit) => cubit.loadProfile(),
    expect: () => const [
      ProfileState(isLoading: true),
      ProfileState(isLoading: false, profile: profile),
    ],
  );

  blocTest<ProfileCubit, ProfileState>(
    'updateProfile validates invalid phone before repository call',
    build: () => ProfileCubit(repository),
    act: (cubit) => cubit.updateProfile(firstName: 'Nguyễn', phone: '123'),
    expect: () => const [
      ProfileState(
        errorMessage: 'Số điện thoại Việt Nam không hợp lệ (VD: 0912345678)',
      ),
    ],
  );
}
