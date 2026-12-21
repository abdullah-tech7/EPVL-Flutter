import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../ui/styles.dart';
import 'app_colors.dart';
import 'fonts.dart';

enum ThemeModeType { light, dark }

abstract final class AppTheme {
  AppTheme._();

  static SystemUiOverlayStyle get overlayStyle =>
      overlayStyleFor(ThemeModeType.light);

  static SystemUiOverlayStyle overlayStyleFor(ThemeModeType mode) {
    final isDark = mode == ThemeModeType.dark;
    return SystemUiOverlayStyle(
      statusBarColor: isDark ? Colors.black : AppColors.palette.background,
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
    );
  }

  static ThemeData build({
    required ThemeModeType mode,
    required ThemeColors themeColor,
  }) {
    final colors = AppColors.getColors(themeColor);
    final isDark = mode == ThemeModeType.dark;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: colors.primary,
      brightness: isDark ? Brightness.dark : Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      fontFamily: AppFontFamily.cairo,
      scaffoldBackgroundColor: isDark ? colorScheme.surface : colors.background,
      primaryColor: colors.primary,
      appBarTheme: AppBarTheme(
        backgroundColor: isDark ? colorScheme.surface : colors.background,
        foregroundColor: colorScheme.onSurface,
        systemOverlayStyle: overlayStyleFor(mode),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: isDark ? colorScheme.surface : colors.background,
        selectedItemColor: colors.primary,
        unselectedItemColor: colorScheme.onSurface.withValues(alpha: 0.6),
        selectedLabelStyle: AppTextStyle.bottomNavSelected,
        unselectedLabelStyle: AppTextStyle.bottomNavUnSelected,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      textTheme: TextTheme(
        bodyMedium: TextStyle(color: colorScheme.onSurface, fontSize: 16.sp),
      ),
    );
  }

  static void hideSystemUI() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  static void showOnlyTopSystemUi() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }
}
