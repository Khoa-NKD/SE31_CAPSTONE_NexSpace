import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:core/core.dart';
import 'package:feature_workspaces/src/domain/repositories/workspaces_repository.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorite_ids_cubit.dart';
import 'package:feature_workspaces/src/presentation/cubit/favorite_ids_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements WorkspacesRepository {}

class _FakeSessionReader implements SessionReader {
  final _controller = StreamController<SessionSnapshot>.broadcast();
  SessionSnapshot _snapshot = const SessionSnapshot();

  void signIn() {
    _snapshot = const SessionSnapshot(userId: '1', role: 'USER');
    _controller.add(_snapshot);
  }

  @override
  Stream<SessionSnapshot> get changes => _controller.stream;

  @override
  SessionSnapshot get current => _snapshot;

  @override
  bool get isAuthenticated => _snapshot.isAuthenticated;

  @override
  String? get role => _snapshot.role;

  @override
  String? get userId => _snapshot.userId;

  Future<void> dispose() => _controller.close();
}

void main() {
  late _MockRepo repository;
  late _FakeSessionReader sessionReader;

  setUp(() {
    repository = _MockRepo();
    sessionReader = _FakeSessionReader();
  });

  tearDown(() => sessionReader.dispose());

  test('toggleFavorite returns false when unauthenticated', () async {
    final cubit = FavoriteIdsCubit(repository, sessionReader);
    final allowed = await cubit.toggleFavorite(10);
    expect(allowed, isFalse);
    verifyNever(() => repository.addFavorite(any()));
    await cubit.close();
  });

  blocTest<FavoriteIdsCubit, FavoriteIdsState>(
    'toggleFavorite rolls back optimistic state if backend call fails',
    build: () {
      when(
        () => repository.getMyFavoriteIds(),
      ).thenAnswer((_) async => const Ok({10}));
      when(
        () => repository.addFavorite(20),
      ).thenAnswer((_) async => const Err(ServerFailure('Lỗi lưu')));
      sessionReader.signIn();
      return FavoriteIdsCubit(repository, sessionReader);
    },
    act: (cubit) async {
      await Future<void>.delayed(Duration.zero);
      await cubit.toggleFavorite(20);
    },
    verify: (cubit) {
      expect(cubit.state.favoriteIds, {10});
      expect(cubit.state.errorMessage, 'Lỗi lưu');
    },
  );
}
