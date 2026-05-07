import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:gyanswipe_mobile/core/router/app_routes.dart';
import 'package:gyanswipe_mobile/shared/constants/app_route_paths.dart';

final appRouter = GoRouter(
  initialLocation: AppRoutePaths.feed,
  routes: AppRoutes.routes.map((route) {
    if (route.children != null && route.children!.isNotEmpty) {
      return ShellRoute(
        builder:
            route.builder ??
            (context, state, child) => route.page ?? Placeholder(),
        routes: route.children!
            .map(
              (child) => GoRoute(
                path: child.path,
                pageBuilder: (context, state) => NoTransitionPage(
                  key: state.pageKey,
                  child: child.page ?? Placeholder(),
                ),
              ),
            )
            .toList(),
      );
    }
    return GoRoute(
      path: route.path,
      name: route.name,
      pageBuilder: (context, state) {
        if (route.pageBuilder != null) {
          return route.pageBuilder!(context, state);
        }
        return NoTransitionPage(
          key: state.pageKey,
          child: route.page ?? Placeholder(),
        );
      },
    );
  }).toList(),
);
