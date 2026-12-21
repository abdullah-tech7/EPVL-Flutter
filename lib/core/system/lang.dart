import 'dart:ui' show PlatformDispatcher;

import 'pref.dart';

/// Resolves and persists the app's selected language.
class AppLang {
  static const String _preferenceKey = 'app.language';

  final Pref pref;
  final List<String> supportedLocales;
  final String fallbackLocale;

  AppLang(
    this.pref, {
    required this.supportedLocales,
    required this.fallbackLocale,
  }) : assert(supportedLocales.length > 0);

  String get device => PlatformDispatcher.instance.locale.languageCode;

  String get current {
    final saved = pref.getString(_preferenceKey);
    if (saved != null && supportedLocales.contains(saved)) return saved;
    if (supportedLocales.contains(device)) return device;
    if (supportedLocales.contains(fallbackLocale)) return fallbackLocale;
    return supportedLocales.first;
  }

  Future<void> setCurrent(String languageCode) async {
    if (!supportedLocales.contains(languageCode)) {
      throw ArgumentError.value(
        languageCode,
        'languageCode',
        'Language is not listed in supportedLocales.',
      );
    }
    await pref.setString(_preferenceKey, languageCode);
  }

  bool supports(String languageCode) => supportedLocales.contains(languageCode);
}
