import 'package:flutter/material.dart';
import 'package:gyanswipe_mobile/features/main/presentation/widgets/main_bottom_navigation.dart';

class MainShell extends StatefulWidget {
  final Widget? child;
  const MainShell({super.key, required this.child});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: MainBottomNavigation(),
    );
  }
}
