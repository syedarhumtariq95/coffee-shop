import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../configs/images/custom_image.dart';
import '../../../../configs/images/images_path.dart';
import '../../../../configs/icons/custom_icon.dart';
import '../../../../configs/icons/icons_path.dart';
import '../../../../configs/theme/theme_colors.dart';
import '../delivery/widgets/delivery_status_card.dart';

class DeliveryScreen extends StatelessWidget {
  const DeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.kThemeBackgroundColor,
      body: Stack(
        children: [
          CustomImage(
            path: CustomImagesPath.mapsPath,
            width: double.infinity,
            height: 0.76.sh,
            fit: BoxFit.cover,
          ),

          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 12.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: ThemeColors.kMapBoxColor,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: CustomIcons(
                        iconPath: CustomIconsPath.arrowleftPath,
                        size: 20.w,
                        color: ThemeColors.kFontBlackColor,
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: ThemeColors.kBoxxGreyColor,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: CustomIcons(
                      iconPath: CustomIconsPath.gpsPath,
                      size: 20.w,
                      color: ThemeColors.kFontBlackColor,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Align(alignment: Alignment.bottomCenter, child: DeliveryStatusCard()),
        ],
      ),
    );
  }
}
