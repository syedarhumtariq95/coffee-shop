import 'package:coffee_shop_ui/src/ui/presentation/screens/order/widgets/arrow_row_box.dart';
import 'package:coffee_shop_ui/src/ui/presentation/screens/order/widgets/cart_item_row.dart';
import 'package:coffee_shop_ui/src/ui/presentation/screens/order/widgets/icon_text_box.dart';
import 'package:coffee_shop_ui/src/ui/presentation/screens/order/widgets/order_header_row.dart';
import 'package:coffee_shop_ui/src/ui/presentation/screens/order/widgets/payment_option_card.dart';
import 'package:coffee_shop_ui/src/ui/presentation/screens/order/widgets/slider_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../configs/app/fonts_configs.dart';
import '../../../../configs/icons/icons_path.dart';
import '../../../../configs/images/images_path.dart';
import '../../../../configs/router/routes.dart';
import '../../../../configs/router/screen_navigation_service.dart';
import '../../../../configs/texts/texts.dart';
import '../../../../configs/theme/theme_colors.dart';

class OrderScreen extends StatelessWidget {
  final VoidCallback? onProfileTap;

  const OrderScreen({super.key, this.onProfileTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.kThemeBackgroundColor,

      bottomNavigationBar: SafeArea(
        child: PaymentOptionCard(
          onButtonTap: () {
            ScreenNavigationService.navigationPush(
              CustomRouter.deliveryScreenRouteName,
              replacement: true,
            );
          },
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 0.08.sw, vertical: 0.02.sh),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OrderHeaderRow(
                backIconPath: CustomIconsPath.arrowleftPath,
                onBackTap: () => Navigator.pop(context),
                title: CustomTexts.detail,
              ),

              SizedBox(height: 0.03.sh),

              SlideSelector(items: [CustomTexts.deliver, CustomTexts.pickup]),

              SizedBox(height: 0.04.sh),

              Text(
                CustomTexts.deliveryaddress,
                style: FontTheme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: ThemeColors.kFontBlackColor,
                  fontSize: 24.sp,
                ),
              ),

              SizedBox(height: 0.025.sh),

              Text(
                CustomTexts.ji,
                style: FontTheme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: ThemeColors.kFontBlackColor,
                  fontSize: 20.sp,
                ),
              ),

              SizedBox(height: 6.h),

              Text(
                CustomTexts.kpg,
                style: FontTheme.textTheme.bodyMedium?.copyWith(
                  color: ThemeColors.kThemeGreyColor,
                  fontSize: 18.sp,
                ),
              ),

              SizedBox(height: 0.025.sh),

              Row(
                children: [
                  Expanded(
                    child: IconTextButton(
                      text: CustomTexts.editaddress,
                      iconPath: CustomIconsPath.editPath,
                      onTap: () {},
                    ),
                  ),
                  SizedBox(width: 0.03.sw),
                  Expanded(
                    child: IconTextButton(
                      text: CustomTexts.addnote,
                      iconPath: CustomIconsPath.notepadPath,
                      onTap: () {},
                    ),
                  ),
                ],
              ),

              SizedBox(height: 0.02.sh),

              Divider(color: ThemeColors.kLineGreyColor, thickness: 1.h),

              SizedBox(height: 0.02.sh),

              CartItemRow(
                imagePath: CustomImagesPath.coffeePath,
                title: CustomTexts.caffemoche,
                subTitle: CustomTexts.caffemoche,
              ),

              SizedBox(height: 0.02.sh),

              Divider(color: ThemeColors.kLinePinksColor, thickness: 4.h),

              SizedBox(height: 0.025.sh),

              ArrowRowBox(),

              SizedBox(height: 0.035.sh),

              Text(
                CustomTexts.payment,
                style: FontTheme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: ThemeColors.kFontBlackColor,
                  fontSize: 24.sp,
                ),
              ),

              SizedBox(height: 0.025.sh),

              _priceRow(CustomTexts.price, CustomTexts.prices),
              SizedBox(height: 0.015.sh),
              _deliveryFeeRow(),

              SizedBox(height: 0.12.sh),
            ],
          ),
        ),
      ),
    );
  }

  Widget _priceRow(String title, String value) {
    return Row(
      children: [
        Text(
          title,
          style: FontTheme.textTheme.bodyMedium?.copyWith(
            color: ThemeColors.kFontDarkGreyColor,
            fontSize: 20.sp,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: FontTheme.textTheme.bodyMedium?.copyWith(
            color: ThemeColors.kFontDarkGreyColor,
            fontWeight: FontWeight.w600,
            fontSize: 20.sp,
          ),
        ),
      ],
    );
  }

  Widget _deliveryFeeRow() {
    return Row(
      children: [
        Text(
          CustomTexts.deliveryfee,
          style: FontTheme.textTheme.bodyMedium?.copyWith(
            color: ThemeColors.kFontDarkGreyColor,
            fontSize: 20.sp,
          ),
        ),
        const Spacer(),
        Text(
          CustomTexts.fees,
          style: FontTheme.textTheme.bodyMedium?.copyWith(
            decoration: TextDecoration.lineThrough,
            color: ThemeColors.kFontDarkGreyColor,
            fontSize: 20.sp,
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          CustomTexts.feess,
          style: FontTheme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: ThemeColors.kFontDarkGreyColor,
            fontSize: 20.sp,
          ),
        ),
      ],
    );
  }
}
