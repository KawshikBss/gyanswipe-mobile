import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

class AppRoute {
  final String path;
  final String name;
  final IconData? icon;
  final String? iconImage;
  final Widget? appBar;
  final Widget? page;
  final Widget Function(BuildContext, GoRouterState, Widget)? builder;
  final Function(BuildContext, GoRouterState)? pageBuilder;
  final List<AppRoute>? children;

  const AppRoute({
    required this.path,
    required this.name,
    this.icon,
    this.iconImage,
    this.appBar,
    this.page,
    this.builder,
    this.pageBuilder,
    this.children,
  });
}
