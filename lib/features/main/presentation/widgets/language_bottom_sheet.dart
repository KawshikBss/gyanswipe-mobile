import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gyanswipe_mobile/core/providers/locale_provider.dart';

class LanguageBottomSheet extends ConsumerStatefulWidget {
  const LanguageBottomSheet({super.key});

  @override
  ConsumerState<LanguageBottomSheet> createState() =>
      _LanguageBottomSheetState();
}

class _LanguageBottomSheetState extends ConsumerState<LanguageBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: const Text('English'),
            onTap: () {
              ref.read(localeProvider.notifier).changeLanguage('en');
              Navigator.pop(context);
            },
          ),
          ListTile(
            title: const Text('বাংলা'),
            onTap: () {
              ref.read(localeProvider.notifier).changeLanguage('bn');
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
