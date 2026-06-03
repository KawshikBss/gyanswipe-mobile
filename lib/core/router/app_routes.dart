import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gyanswipe_mobile/core/router/app_route.dart';
import 'package:gyanswipe_mobile/features/category/presentation/screens/categories_screen.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/screens/content_screen.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/screens/feeds_screen.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/screens/profile_screen.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/screens/saved_screen.dart';
import 'package:gyanswipe_mobile/features/feed/presentation/screens/search_screen.dart';
import 'package:gyanswipe_mobile/features/main/presentation/screens/main_shell.dart';
import 'package:gyanswipe_mobile/features/main/presentation/widgets/feed_app_bar.dart';
import 'package:gyanswipe_mobile/features/main/presentation/widgets/profile_app_bar.dart';
import 'package:gyanswipe_mobile/shared/constants/app_route_paths.dart';

class AppRoutes {
  static final List<AppRoute> routes = [
    AppRoute(
      name: 'main',
      path: AppRoutePaths.main,
      builder: (context, state, child) =>
          MainShell(routerState: state, child: child),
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
    AppRoute(
      name: 'categories',
      path: AppRoutePaths.categories,
      page: CategoriesScreen(),
    ),
  ];

  static final List<AppRoute> mainRoutes = [
    AppRoute(
      path: AppRoutePaths.feed,
      icon: Icons.home_filled,
      name: 'Feed',
      page: const FeedsScreen(),
      appBar: FeedAppBar(),
    ),
    AppRoute(
      path: AppRoutePaths.search,
      icon: Icons.search,
      name: 'Search',
      page: const SearchScreen(),
    ),
    AppRoute(
      path: AppRoutePaths.saved,
      icon: Icons.bookmark_rounded,
      name: 'Saved',
      page: const SavedScreen(),
    ),
    AppRoute(
      path: AppRoutePaths.profile,
      icon: Icons.person,
      name: 'Profile',
      page: const ProfileScreen(),
      appBar: const ProfileAppBar(),
    ),
  ];
}
