import 'package:coffee_shop_ui/src/configs/texts/texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/app/fonts_configs.dart';
import '../../../../../configs/icons/custom_icon.dart';
import '../../../../../configs/icons/icons_path.dart';
import '../../../../../configs/texts/custom_text.dart';
import '../../../../../configs/theme/theme_colors.dart';

class DetailIconRow extends StatelessWidget {
  final String title;

  const DetailIconRow({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final boxIcons = [
      CustomIconsPath.bikePath,
      CustomIconsPath.beanPath,
      CustomIconsPath.milkboxxPath,
    ];

    return Row(
      children: [
        CustomText(
          title,
          style: FontTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w400,
            color: ThemeColors.kThemeGreyColor,
            fontSize: 18.sp,
          ),
        ),

        Spacer(),

        Row(
          children: List.generate(3, (index) {
            return Padding(
              padding: EdgeInsets.only(left: index == 0 ? 0 : 12.w),
              child: Container(
                height: 56.h,
                width: 56.w,
                decoration: BoxDecoration(
                  color: ThemeColors.kBoxxGreyColor,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Center(
                  child: CustomIcons(
                    iconPath: boxIcons[index],
                    size: 20.w,
                    color: ThemeColors.kThemeBrownColor,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
