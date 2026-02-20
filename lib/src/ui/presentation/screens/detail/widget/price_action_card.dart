import 'package:coffee_shop_ui/src/ui/generics/widgets/button/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/router/routes.dart';
import '../../../../../configs/router/screen_navigation_service.dart';
import '../../../../../configs/texts/custom_text.dart';
import '../../../../../configs/texts/texts.dart';
import '../../../../../configs/theme/theme_colors.dart';
import '../../../../../configs/app/fonts_configs.dart';

class PriceActionCardBottom extends StatelessWidget {
  final String subText;
  final String priceText;
  final VoidCallback onTap;

  const PriceActionCardBottom({
    super.key,
    required this.subText,
    required this.priceText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      padding: EdgeInsets.symmetric(horizontal: 0.07.sw, vertical: 0.02.sh),
      decoration: BoxDecoration(
        color: ThemeColors.kFontWhiteColor,
        borderRadius: BorderRadius.circular(28.r),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomText(
                  subText,
                  style: FontTheme.textTheme.bodyMedium?.copyWith(
                    color: ThemeColors.kThemeGreyColor,
                    fontSize: 16.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                CustomText(
                  priceText,
                  style: FontTheme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: ThemeColors.kThemeBrownColor,
                    fontSize: 22.sp,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: 0.04.sw),

          Expanded(
            flex: 3,
            child: SizedBox(
              height: 0.08.sh,
              child: CustomButton(
                text: CustomTexts.buy,
                onPressed: () {
                  ScreenNavigationService.navigationPush(
                    CustomRouter.orderScreenRouteName,
                    replacement: true,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
