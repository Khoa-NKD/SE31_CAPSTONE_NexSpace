import 'package:api_sdk/api_sdk.dart';
import 'package:app/src/app.dart';
import 'package:app/src/services/token_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

void main() {
  // Composition root: build the real dependencies once, here.
  final tokenStorage = SecureTokenStorage();
  final apiClient = ApiClient(
    baseUrl: ApiConfig.apiBaseUrl,
    tokenProvider: tokenStorage.readAccessToken,
  );

  runApp(
    App(
      storyRepository: StoryRepository(),
      apiClient: apiClient,
      tokenStorage: tokenStorage,
    ),
  );
}
