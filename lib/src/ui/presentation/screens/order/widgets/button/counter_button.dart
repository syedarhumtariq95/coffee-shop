import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../configs/icons/custom_icon.dart';
import '../../../../../../configs/theme/theme_colors.dart';

class CounterButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback? onTap;

  const CounterButton({required this.iconPath, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ThemeColors.kFontWhiteColor,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Padding(
          padding: EdgeInsets.all(8.r),
          child: CustomIcons(iconPath: iconPath, size: 16.sp),
        ),
      ),
    );
  }
}
