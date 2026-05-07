import 'package:go_router/go_router.dart';
import 'package:gyanswipe_mobile/core/router/app_route.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/screens/content_screen.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/screens/feeds_screen.dart';
import 'package:gyanswipe_mobile/features/main/presentation/screens/main_shell.dart';
import 'package:gyanswipe_mobile/shared/constants/app_route_paths.dart';

class AppRoutes {
  static final List<AppRoute> routes = [
    AppRoute(
      name: 'main',
      path: AppRoutePaths.main,
      builder: (context, state, child) => MainShell(child: child),
      children: mainRoutes,
    ),
    AppRoute(
      name: 'content',
      path: AppRoutePaths.content,
      pageBuilder: (context, state) {
        final id = state.pathParameters['id']!;
        return NoTransitionPage(child: ContentScreen(contentId: id));
      },
    ),
  ];

  static final List<AppRoute> mainRoutes = [
    AppRoute(path: AppRoutePaths.feed, name: 'Feed', page: const FeedsScreen()),
  ];
}
