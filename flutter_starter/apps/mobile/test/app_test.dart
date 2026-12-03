import 'package:core/module.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/app/app.dart';
import 'package:mobile/app/injection.dart';
import 'package:network/network.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _InMemoryTokenStore implements TokenStore {
  String? _token;

  @override
  Future<void> clear() async => _token = null;

  @override
  Future<String?> read() async => _token;

  @override
  Future<void> write(String token) async => _token = token;
}

void main() {
  setUp(() async {
    await getIt.reset();
    SharedPreferences.setMockInitialValues({});
    await configureDependencies(
      environmentConfig: const AppEnvironmentConfig(
        apiBaseUrl: 'https://api.example.com',
      ),
    );
    await getIt.unregister<TokenStore>();
    getIt.registerLazySingleton<TokenStore>(_InMemoryTokenStore.new);
  });

  tearDown(() async {
    await getIt.reset();
  });

  testWidgets('App shell renders LandingPage at root route', (tester) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    expect(find.text('NexSpace'), findsOneWidget);
  });

  testWidgets('Protected favorites route redirects guest to login', (
    tester,
  ) async {
    await tester.pumpWidget(const App(initialLocation: AppRoutes.favorites));
    await tester.pumpAndSettle();

    expect(find.text('Chào mừng trở lại'), findsOneWidget);
  });
}
