import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/icons/custom_icon.dart';
import '../../../../../configs/texts/custom_text.dart';
import '../../../../../configs/theme/theme_colors.dart';

class IconTextButton extends StatelessWidget {
  final String text;
  final String iconPath;
  final VoidCallback onTap;

  const IconTextButton({
    super.key,
    required this.text,
    required this.iconPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ThemeColors.kFontWhiteColor,

      child: InkWell(
        onTap: onTap,

        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22.r),
            border: Border.all(color: ThemeColors.kFontBlackColor),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomIcons(
                iconPath: iconPath,
                size: 18.sp,
                color: ThemeColors.kFontBlackColor,
              ),
              SizedBox(width: 6.w),
              CustomText(
                text,
                style: TextStyle(
                  color: ThemeColors.kFontBlackColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
