import 'package:flutter/material.dart';
import 'package:gyanswipe_mobile/features/main/presentation/widgets/profile_app_drawer.dart';

class ProfileAppBar extends StatefulWidget {
  const ProfileAppBar({super.key});

  @override
  State<ProfileAppBar> createState() => _ProfileAppBarState();
}

class _ProfileAppBarState extends State<ProfileAppBar> {
  _onMenuPressed() {
    showDialog(
      context: context,
      builder: (content) => Dialog.fullscreen(child: ProfileAppDrawer()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Image.asset('assets/images/logo.png', height: 32),
      actions: [
        IconButton(onPressed: _onMenuPressed, icon: const Icon(Icons.menu)),
      ],
    );
  }
}
