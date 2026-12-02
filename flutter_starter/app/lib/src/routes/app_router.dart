import 'package:app/src/config/app_strings.dart';
import 'package:app/src/screens/home/home_screen.dart';
import 'package:app/src/screens/story_detail/story_detail_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

abstract final class AppRoutes {
  static const home = '/';

  /// Expects a [Story] as the route argument.
  static const story = '/story';
}

abstract final class AppRouter {
  static Route<void> onGenerateRoute(RouteSettings settings) {
    final page = switch ((settings.name, settings.arguments)) {
      (AppRoutes.home, _) => const HomeScreen(),
      (AppRoutes.story, final Story story) => StoryDetailScreen(story: story),
      _ => const _NotFoundScreen(),
    };
    return MaterialPageRoute<void>(builder: (_) => page, settings: settings);
  }
}

class _NotFoundScreen extends StatelessWidget {
  const _NotFoundScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: const Center(child: Text(AppStrings.pageNotFound)),
    );
  }
}
