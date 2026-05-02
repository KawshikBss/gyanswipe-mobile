import 'package:gyanswipe_mobile/core/router/app_route.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/screens/feeds_screen.dart';
import 'package:gyanswipe_mobile/features/main/presentation/screens/main_shell.dart';
import 'package:gyanswipe_mobile/shared/constants/app_route_paths.dart';

final List<AppRoute> AppRoutes = [
  AppRoute(
    name: 'main',
    path: AppRoutePaths.main,
    builder: (context, state, child) => MainShell(child: child),
    children: mainRoutes,
  ),
];

final List<AppRoute> mainRoutes = [
  AppRoute(path: AppRoutePaths.feed, name: 'Feed', page: const FeedsScreen()),
];
