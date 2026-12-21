import 'package:material_ui/material_ui.dart';

enum ThemeColors { defaultColor, green, blue }

/// Default palettes that an app may keep or replace with its own brand colors.
abstract final class AppColors {
  AppColors._();

  static const ColorsPalette defaultColor = ColorsPalette(
    primary: Color(0xFF087E8B),
    background: Color(0xFFF7F9FA),
    text: Color(0xFF202A30),
    error: Color(0xFFB3261E),
  );

  static const ColorsPalette green = ColorsPalette(
    primary: Color(0xFF2E7D32),
    background: Color(0xFFF4F8F3),
    text: Color(0xFF202A30),
    error: Color(0xFFB3261E),
  );

  static const ColorsPalette blue = ColorsPalette(
    primary: Color(0xFF1565C0),
    background: Color(0xFFF4F7FB),
    text: Color(0xFF202A30),
    error: Color(0xFFB3261E),
  );

  static ThemeColors current = ThemeColors.defaultColor;

  static void setTheme(ThemeColors value) {
    current = value;
  }

  static ColorsPalette get palette => getColors(current);

  static ColorsPalette getColors(ThemeColors themeColor) =>
      switch (themeColor) {
        ThemeColors.green => green,
        ThemeColors.blue => blue,
        ThemeColors.defaultColor => defaultColor,
      };

  static UiPalette get ui {
    final colors = palette;
    return UiPalette(
      appBarTitle: colors.text,
      actionBarColor: colors.primary,
      actionBarDangerColor: colors.error,
      success: const Color(0xFF2E7D32),
      warning: const Color(0xFFF9A825),
      info: const Color(0xFF1976D2),
      surface: colors.background,
      surfaceVariant: const Color(0xFFE8ECEF),
      border: const Color(0xFFB8C2C8),
      divider: const Color(0xFFDDE2E5),
      muted: const Color(0xFF687780),
      disabled: const Color(0xFF9AA5AA),
      error: Color(0xFF8B0404),
    );
  }
}

class ColorsPalette {
  final Color primary;
  final Color background;
  final Color text;
  final Color error;

  const ColorsPalette({
    required this.primary,
    required this.background,
    required this.text,
    required this.error,
  });
}

class UiPalette {
  final Color success;
  final Color warning;
  final Color error;
  final Color info;
  final Color surface;
  final Color surfaceVariant;
  final Color border;
  final Color divider;
  final Color muted;
  final Color disabled;
  final Color appBarTitle;
  final Color actionBarColor;
  final Color actionBarDangerColor;

  const UiPalette({
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
    required this.surface,
    required this.surfaceVariant,
    required this.border,
    required this.divider,
    required this.muted,
    required this.disabled,
    required this.appBarTitle,
    required this.actionBarColor,
    required this.actionBarDangerColor,
  });
}
