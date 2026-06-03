import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gyanswipe_mobile/core/providers/locale_provider.dart';
import 'package:gyanswipe_mobile/features/main/presentation/widgets/language_bottom_sheet.dart';

class ProfileAppDrawer extends ConsumerStatefulWidget {
  const ProfileAppDrawer({super.key});

  @override
  ConsumerState<ProfileAppDrawer> createState() => _ProfileAppDrawerState();
}

class _ProfileAppDrawerState extends ConsumerState<ProfileAppDrawer> {
  _onClosed() {
    Navigator.of(context).pop();
  }

  _onLanguagePressed() {
    showModalBottomSheet(
      context: context,
      builder: (_) => const LanguageBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = ref.watch(localeProvider).languageCode;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings & Activity'),
        leading: IconButton(
          onPressed: _onClosed,
          icon: const Icon(Icons.arrow_back_ios_new_outlined),
        ),
        centerTitle: true,
        forceMaterialTransparency: true,
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.language_outlined),
            title: const Text('Language'),
            onTap: _onLanguagePressed,
            trailing: Text(lang.toUpperCase()),
          ),
          ListTile(
            leading: const Icon(Icons.bookmark_outline),
            title: const Text('Saved'),
            onTap: () {},
            trailing: const Icon(Icons.arrow_forward_ios_outlined),
          ),
          ListTile(
            leading: const Icon(Icons.ssid_chart_outlined),
            title: const Text('Your Activity'),
            onTap: () {},
            trailing: const Icon(Icons.arrow_forward_ios_outlined),
          ),
        ],
      ),
    );
  }
}
