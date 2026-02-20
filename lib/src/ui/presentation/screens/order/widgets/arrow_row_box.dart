import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/icons/custom_icon.dart';
import '../../../../../configs/icons/icons_path.dart';
import '../../../../../configs/texts/custom_text.dart';
import '../../../../../configs/texts/texts.dart';
import '../../../../../configs/theme/theme_colors.dart';
import '../../../../../configs/app/fonts_configs.dart';

class ArrowRowBox extends StatelessWidget {
  const ArrowRowBox({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60.h,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: ThemeColors.kFontWhiteColor,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: ThemeColors.kLineGreyColor),
      ),
      child: Row(
        children: [
          CustomIcons(
            iconPath: CustomIconsPath.percentPath,
            size: 20.sp,
            color: ThemeColors.kThemeBrownColor,
          ),

          SizedBox(width: 10.w),

          CustomText(
            CustomTexts.discount,
            style: FontTheme.textTheme.bodyLarge?.copyWith(
              color: ThemeColors.kFontBlackColor,
              fontWeight: FontWeight.w500,
              fontSize: 20.sp,
            ),
          ),

          const Spacer(),

          InkWell(
            onTap: () {},
            child: CustomIcons(
              iconPath: CustomIconsPath.arrowrightPath,
              size: 18.sp,
              color: ThemeColors.kFontBlackColor,
            ),
          ),
        ],
      ),
    );
  }
}
