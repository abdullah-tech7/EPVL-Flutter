import 'package:material_ui/material_ui.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/system/lang.dart';
import 'core/system/pref.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final sp = await SharedPreferences.getInstance();
  final pref = Pref(sp);
  final lang = AppLang(
    pref,
    supportedLocales: const ['ar', 'en'],
    fallbackLocale: 'ar',
  );

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('ar'), Locale('en')],
      fallbackLocale: const Locale('ar'),
      startLocale: Locale(lang.current),
      path: 'assets/translations',
      child: const App(),
    ),
  );
}
