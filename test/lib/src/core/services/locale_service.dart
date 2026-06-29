import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleService {
  static const _key = 'locale_code';
  static const _supportedCodes = {'en', 'ru', 'ar'};

  static final notifier = ValueNotifier<Locale>(const Locale('en'));

  static Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_key) ?? _deviceLocaleCode();
    notifier.value = Locale(code);
  }

  static Future<void> setLocale(Locale locale) async {
    notifier.value = locale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, locale.languageCode);
  }

  static String _deviceLocaleCode() {
    final locales = WidgetsBinding.instance.platformDispatcher.locales;
    for (final locale in locales) {
      final code = locale.languageCode;
      if (_supportedCodes.contains(code)) return code;
    }

    final code = WidgetsBinding.instance.platformDispatcher.locale.languageCode;
    if (_supportedCodes.contains(code)) return code;

    return 'en';
  }
}
