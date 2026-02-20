import 'package:coffee_shop_ui/src/configs/texts/texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/theme/theme_colors.dart';
import '../../../../../configs/texts/custom_text.dart';
import '../../../../../configs/app/fonts_configs.dart';

class FavouriteHeaderRow extends StatelessWidget {
  final String title;

  const FavouriteHeaderRow({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CustomText(
        CustomTexts.favourite,
        textAlign: TextAlign.center,
        style: FontTheme.textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: ThemeColors.kFontBlackColor,
          fontSize: 20.sp,
        ),
      ),
    );
  }
}
