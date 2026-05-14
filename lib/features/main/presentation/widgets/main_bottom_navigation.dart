import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gyanswipe_mobile/core/router/app_routes.dart';

class MainBottomNavigation extends StatefulWidget {
  const MainBottomNavigation({super.key});

  @override
  State<MainBottomNavigation> createState() => _MainBottomNavigationState();
}

class _MainBottomNavigationState extends State<MainBottomNavigation> {
  late int _currentIndex;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      _currentIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      onTap: (index) {
        setState(() {
          _currentIndex = index;
        });
        final route = AppRoutes.mainRoutes[index].path;
        context.push(route);
      },
      currentIndex: _currentIndex,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      selectedItemColor: Colors.deepOrangeAccent,
      unselectedItemColor: Colors.black,
      items: AppRoutes.mainRoutes.map((route) {
        return BottomNavigationBarItem(
          icon: Icon(route.icon, size: 26),
          label: route.name,
        );
      }).toList(),
    );
  }
}
