import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../../configs/app/fonts_configs.dart';
import '../../../../../configs/icons/custom_icon.dart';
import '../../../../../configs/icons/icons_path.dart';
import '../../../../../configs/texts/custom_text.dart';
import '../../../../../configs/theme/theme_colors.dart';
import '../../favourite/provider/favourite_provider.dart';

class HeaderRow extends StatelessWidget {
  final String title;
  final VoidCallback? onBackTap;
  final Map<String, dynamic>? itemData;

  const HeaderRow({
    super.key,
    required this.title,
    this.onBackTap,
    this.itemData,
  });

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final bool isFavorite = itemData != null
        ? favoritesProvider.isFavorite(itemData!['title'])
        : false;

    return Row(
      children: [
        InkWell(
          onTap: onBackTap,
          child: Container(
            height: 40.h,
            width: 40.w,
            padding: EdgeInsets.all(8.h),
            child: CustomIcons(
              iconPath: CustomIconsPath.arrowleftPath,
              size: 24.sp,
              color: ThemeColors.kFontBlackColor,
            ),
          ),
        ),

        SizedBox(width: 12.w),

        Expanded(
          child: CustomText(
            title,
            textAlign: TextAlign.center,
            style: FontTheme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: ThemeColors.kFontBlackColor,
              fontSize: 20.sp,
            ),
          ),
        ),

        if (itemData != null)
          GestureDetector(
            onTap: () {
              favoritesProvider.toggleFavorite(itemData!);
            },
            child: Container(
              height: 40.h,
              width: 40.w,
              padding: EdgeInsets.all(8.h),
              child: CustomIcons(
                iconPath: isFavorite
                    ? CustomIconsPath.heartfilledPath
                    : CustomIconsPath.heartPath,
                size: 24.sp,
                color: isFavorite
                    ? ThemeColors.kThemeBrownColor
                    : ThemeColors.kFontBlackColor,
              ),
            ),
          ),
      ],
    );
  }
}
