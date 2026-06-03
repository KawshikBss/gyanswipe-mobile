import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gyanswipe_mobile/core/router/app_routes.dart';
import 'package:gyanswipe_mobile/features/main/presentation/widgets/main_bottom_navigation.dart';

class MainShell extends StatefulWidget {
  final GoRouterState? routerState;
  final Widget? child;
  const MainShell({super.key, this.routerState, required this.child});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: widget.child,
      bottomNavigationBar: MainBottomNavigation(),
    );
  }

  PreferredSizeWidget? _buildAppBar() {
    final routePath = widget.routerState?.fullPath;
    final appRoute = AppRoutes.mainRoutes
        .where((route) => route.path == routePath)
        .firstOrNull;
    if (appRoute != null && appRoute.appBar != null) {
      return PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: appRoute.appBar!,
      );
    }
    return null;
  }
}
