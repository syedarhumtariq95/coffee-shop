import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/icons/custom_icon.dart';
import '../../../../../configs/icons/icons_path.dart';
import '../../../../../configs/images/custom_image.dart';
import '../../../../../configs/images/images_path.dart';
import '../../../../../configs/texts/custom_text.dart';
import '../../../../../configs/texts/texts.dart';
import '../../../../../configs/theme/theme_colors.dart';
import '../../../../../configs/app/fonts_configs.dart';

class DeliveryStatusCard extends StatelessWidget {
  const DeliveryStatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(28.r),
      color: ThemeColors.kFontWhiteColor,
      child: Padding(
        padding: EdgeInsets.only(
          left: 20.w,
          right: 20.w,
          top: 50.h,
          bottom: 80.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomText(
              CustomTexts.minutes,
              style: FontTheme.textTheme.headlineMedium?.copyWith(
                fontSize: 22.sp,
                fontWeight: FontWeight.w600,
                color: ThemeColors.kFontBlackColor,
              ),
            ),
            SizedBox(height: 6.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(
                  CustomTexts.deliveryto,
                  style: FontTheme.textTheme.bodyMedium?.copyWith(
                    fontSize: 18.sp,
                    color: ThemeColors.kThemeGreyColor,
                  ),
                ),
                SizedBox(width: 8.w),
                CustomText(
                  CustomTexts.sutoyo,
                  style: FontTheme.textTheme.bodyMedium?.copyWith(
                    fontSize: 18.sp,
                    color: ThemeColors.kFontBlackColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 36.h),

            Row(
              children: List.generate(4, (index) {
                return Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 4.w),
                    height: 6.h,
                    decoration: BoxDecoration(
                      color: index < 3
                          ? ThemeColors.kLineGreenColor
                          : ThemeColors.kProLineGreyColor,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                );
              }),
            ),
            SizedBox(height: 20.h),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: ThemeColors.kLineGreyColor),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 18.w,
                      vertical: 18.h,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: ThemeColors.kLineGreyColor),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: CustomIcons(
                      iconPath: CustomIconsPath.bikePath,
                      size: 22.sp,
                      color: ThemeColors.kThemeBrownColor,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          CustomTexts.delivered,
                          style: FontTheme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            fontSize: 18.sp,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        CustomText(
                          CustomTexts.wewill,
                          style: FontTheme.textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),

            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: CustomImage(
                    path: CustomImagesPath.coffeePath,
                    width: 60.w,
                    height: 64.h,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      CustomTexts.brooklyn,
                      style: FontTheme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 18.sp,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    CustomText(
                      CustomTexts.personal,
                      style: FontTheme.textTheme.bodySmall?.copyWith(
                        color: Colors.grey,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    border: Border.all(color: ThemeColors.kLineGreyColor),
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  child: CustomIcons(
                    iconPath: CustomIconsPath.callPath,
                    size: 20.sp,
                    color: ThemeColors.kFontBlackColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
