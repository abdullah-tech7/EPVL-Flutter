import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../app/app_assets.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'styles.dart';

class MyAppBar {
  static PreferredSize build({
    String title = '',
    List<Widget> actions = const [],
    bool showBack = false,
    VoidCallback? onBack,
  }) {
    assert(!showBack || onBack != null);

    return PreferredSize(
      preferredSize: Size.fromHeight(60.h),
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: AppTheme.overlayStyle,
        child: Container(
          color: AppColors.palette.background,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 5.r),
          child: SafeArea(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  children: [
                    Image.asset(
                      AppAssets.logo,
                      height: 48.h,
                      fit: BoxFit.contain,
                    ),
                    const Spacer(),
                    if (actions.isNotEmpty)
                      IconTheme(
                        data: IconThemeData(color: AppColors.palette.primary),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: actions,
                        ),
                      ),
                    if (showBack)
                      IconButton(
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                        onPressed: onBack,
                        icon: Icon(
                          Icons.arrow_back,
                          size: 18.sp,
                          color: AppColors.palette.text,
                        ),
                      ),
                  ],
                ),
                Padding(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 70.w),
                  child: Center(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: AppTextStyle.appBarTitle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static double get _iconSize => 24.sp;

  static Widget edit({required VoidCallback onPressed}) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(Icons.edit, size: _iconSize),
    );
  }

  static Widget delete({required VoidCallback onPressed}) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(
        Icons.delete_forever,
        size: _iconSize,
        color: AppColors.ui.actionBarDangerColor,
      ),
    );
  }
}
