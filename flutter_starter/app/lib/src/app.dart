import 'package:api_sdk/api_sdk.dart';
import 'package:app/src/config/app_strings.dart';
import 'package:app/src/config/app_theme.dart';
import 'package:app/src/routes/app_router.dart';
import 'package:app/src/services/token_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

/// Root widget. Dependencies are passed in so tests can inject fakes, and
/// exposed below with `context.read<T>()`.
class App extends StatelessWidget {
  const App({
    super.key,
    required this.storyRepository,
    required this.apiClient,
    required this.tokenStorage,
  });

  final StoryRepository storyRepository;

  /// Client for your own backend (`API_BASE_URL`); build your repositories
  /// on top of it, e.g. `UserRepository(api: UserApi(context.read()))`.
  final ApiClient apiClient;
  final TokenStorage tokenStorage;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: storyRepository),
        RepositoryProvider.value(value: apiClient),
        RepositoryProvider.value(value: tokenStorage),
      ],
      child: MaterialApp(
        title: AppStrings.appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        initialRoute: AppRoutes.home,
        onGenerateRoute: AppRouter.onGenerateRoute,
      ),
    );
  }
}
