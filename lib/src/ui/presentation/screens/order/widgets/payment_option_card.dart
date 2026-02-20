import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/icons/custom_icon.dart';
import '../../../../../configs/icons/icons_path.dart';
import '../../../../../configs/texts/custom_text.dart';
import '../../../../../configs/texts/texts.dart';
import '../../../../../configs/theme/theme_colors.dart';
import '../../../../../configs/app/fonts_configs.dart';
import '../../../../generics/widgets/button/custom_button.dart';

class PaymentOptionCard extends StatelessWidget {
  final VoidCallback? onButtonTap;

  const PaymentOptionCard({super.key, this.onButtonTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 28.h, horizontal: 24.w),
      decoration: BoxDecoration(
        color: ThemeColors.kFontWhiteColor,
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              CustomIcons(
                iconPath: CustomIconsPath.walletPath,
                size: 30.sp,
                color: ThemeColors.kThemeBrownColor,
              ),

              SizedBox(width: 12.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      CustomTexts.cash,
                      style: FontTheme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 20.sp,
                        color: ThemeColors.kFontBlackColor,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    CustomText(
                      CustomTexts.prices,
                      style: FontTheme.textTheme.bodySmall?.copyWith(
                        fontSize: 16.sp,
                        color: ThemeColors.kThemeBrownColor,
                      ),
                    ),
                  ],
                ),
              ),

              CustomIcons(
                iconPath: CustomIconsPath.arrowdownarrowPath,
                size: 18.sp,
                color: ThemeColors.kFontBlackColor,
              ),
            ],
          ),

          SizedBox(height: 20.h),

          SizedBox(
            width: double.infinity,
            height: 60.h,
            child: CustomButton(
              text: CustomTexts.order,
              onPressed: onButtonTap ?? () {},
            ),
          ),
        ],
      ),
    );
  }
}
