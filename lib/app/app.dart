
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import 'app_router.dart';
import '../features/splash/entry.dart';

class App extends StatefulWidget {
  const App({super.key});

  static void setThemeColor(ThemeColors color) {
    _rebuildApp?.call(color);
  }

  static void Function(ThemeColors color)? _rebuildApp;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    super.initState();

    App._rebuildApp = (ThemeColors color) {
      setState(() => AppColors.setTheme(color));
    };
  }

  @override
  void dispose() {
    App._rebuildApp = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,

          theme: AppTheme.build(
            mode: ThemeModeType.light,
            themeColor: AppColors.current,
          ),
          darkTheme: AppTheme.build(
            mode: ThemeModeType.dark,
            themeColor: AppColors.current,
          ),
          themeMode: ThemeMode.light,

          navigatorKey: AppRoute.navigatorKey,

          locale: context.locale,
          supportedLocales: context.supportedLocales,

          localizationsDelegates: [
            ...context.localizationDelegates,
            ...GlobalMaterialLocalizations.delegates,
          ],

          builder: (context, widget) {
            final media = MediaQuery.of(context);

            return MediaQuery(
              data: media.copyWith(
                textScaler: const TextScaler.linear(1.0),
              ),
              child: widget ?? const SizedBox.shrink(),
            );
          },

          home: child ?? SplashEntry().build(),
        );
      },
    );
  }
}
