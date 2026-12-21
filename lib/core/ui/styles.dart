import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/app_colors.dart';

abstract final class AppTextStyle {
  AppTextStyle._();

  static TextStyle get appBarTitle => TextStyle(
    color: AppColors.ui.appBarTitle,
    fontSize: 19.sp,
    fontWeight: FontWeight.w600,
  );

  static TextStyle get bottomNavSelected =>
      TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w800);

  static TextStyle get bottomNavUnSelected =>
      TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w800);
}
