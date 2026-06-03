import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:gyanswipe_mobile/core/services/locale_service.dart';

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>(
  (ref) => LocaleNotifier(),
);

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier() : super(const Locale('en')) {
    load();
  }

  final _service = LocaleService();

  Future<void> load() async {
    state = await _service.getLocale();
  }

  Future<void> changeLanguage(String code) async {
    await _service.setLocale(code);

    state = Locale(code);
  }
}
