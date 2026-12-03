import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:feature_profile/src/data/models/profile_requests.dart';
import 'package:feature_profile/src/data/models/profile_user_model.dart';
import 'package:feature_profile/src/data/remote/profile_api.dart';
import 'package:feature_profile/src/data/repositories/profile_repository_impl.dart';
import 'package:feature_profile/src/domain/entities/customer_profile.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/network.dart';

class _MockProfileApi extends Mock implements ProfileApi {}

class _FakeSessionUpdater implements SessionUpdater {
  String? syncedName;
  String? syncedAvatar;
  bool cleared = false;

  @override
  void syncUser({
    String? email,
    String? fullName,
    String? avatar,
    String? role,
  }) {
    syncedName = fullName;
    syncedAvatar = avatar;
  }

  @override
  Future<void> clearSession() async {
    cleared = true;
  }
}

void main() {
  late _MockProfileApi api;
  late _FakeSessionUpdater sessionUpdater;
  late ProfileRepositoryImpl repository;

  const model = ProfileUserModel(
    id: 1,
    userName: 'nexuser',
    email: 'nex@nexspace.vn',
    firstName: 'Nguyễn',
    lastName: 'An',
    fullName: 'Nguyễn An',
    avatar: 'https://cdn.example.com/a.jpg',
    verified: true,
  );

  setUpAll(() {
    registerFallbackValue(const UpdateProfileRequest(firstName: 'A'));
    registerFallbackValue(const DeleteAccountRequest(password: 'pw'));
  });

  setUp(() {
    api = _MockProfileApi();
    sessionUpdater = _FakeSessionUpdater();
    repository = ProfileRepositoryImpl(api, sessionUpdater);
  });

  test('updateProfile syncs SessionUpdater on success', () async {
    when(
      () => api.updateProfile(any()),
    ).thenAnswer((_) async => const ApiResponse(data: model));

    final result = await repository.updateProfile(
      firstName: 'Nguyễn',
      lastName: 'An',
      gender: ProfileGender.male,
    );

    expect(result, isA<Ok<CustomerProfile>>());
    expect(sessionUpdater.syncedName, 'Nguyễn An');
    expect(sessionUpdater.syncedAvatar, 'https://cdn.example.com/a.jpg');
  });

  test('uploadAvatarBytes rejects files exceeding 5MB locally', () async {
    final oversized = Uint8List(5 * 1024 * 1024 + 1);
    final result = await repository.uploadAvatarBytes(
      bytes: oversized,
      fileName: 'big.jpg',
    );

    expect(result, isA<Err<CustomerProfile>>());
    verifyNever(() => api.deleteAvatar());
  });

  test('deleteAccount clears session on success', () async {
    when(() => api.deleteAccount(any())).thenAnswer((_) async {});

    final result = await repository.deleteAccount(password: 'secret');

    expect(result, isA<Ok<void>>());
    expect(sessionUpdater.cleared, isTrue);
  });
}
