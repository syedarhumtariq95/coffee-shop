import 'package:coffee_shop_ui/src/configs/icons/custom_icon.dart';
import 'package:coffee_shop_ui/src/configs/icons/icons_path.dart';
import 'package:coffee_shop_ui/src/configs/texts/texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/theme/theme_colors.dart';
import '../../../../../configs/texts/custom_text.dart';
import '../../../../../configs/app/fonts_configs.dart';

class NotificationHeaderRow extends StatelessWidget {
  final String backIconPath;
  final VoidCallback? onBackTap;
  final String title;

  const NotificationHeaderRow({
    super.key,
    required this.backIconPath,
    this.onBackTap,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomText(
            CustomTexts.notification,
            textAlign: TextAlign.center,
            style: FontTheme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: ThemeColors.kFontBlackColor,
              fontSize: 20.sp,
            ),
          ),
        ),
      ],
    );
  }
}
