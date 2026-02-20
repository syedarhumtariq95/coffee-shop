import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/app/fonts_configs.dart';

import '../../../../../configs/texts/custom_text.dart';
import '../../../../../configs/theme/theme_colors.dart';

class CategoryCard extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback? onTap;

  const CategoryCard({
    super.key,
    required this.title,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(94.r),
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? ThemeColors.kThemeBrownColor
              : ThemeColors.kThemeGreyHomeColor,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: CustomText(
              title,
              style: FontTheme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 18.sp,
                color: isSelected
                    ? ThemeColors.kFontWhiteColor
                    : ThemeColors.kFontBlackColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
