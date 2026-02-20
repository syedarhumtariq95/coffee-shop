import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../configs/app/fonts_configs.dart';
import '../../../../configs/theme/theme_colors.dart';

class CustomButton extends StatelessWidget {
  final void Function()? onPressed;
  final String text;
  final double? height;
  final double? width;

  const CustomButton({
    super.key,
    this.onPressed,
    required this.text,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 420.w,
      height: 74.h,
      decoration: BoxDecoration(
        color: ThemeColors.kThemeBrownColor.withOpacity(
          onPressed == null ? 0.8 : 1,
        ),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: TextButton(
        onPressed: onPressed,
        child: Text(
          text,
          style: FontTheme.textTheme.titleSmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 24.sp,
          ),
        ),
      ),
    );
  }
}
