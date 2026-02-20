import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../configs/icons/custom_icon.dart';
import '../../../../configs/icons/icons_path.dart';

import '../../../../configs/theme/theme_colors.dart';

class CustomBottomNavBar extends StatelessWidget {
  final Function(int)? onItemSelected;
  final int currentIndex;

  const CustomBottomNavBar({
    super.key,
    this.onItemSelected,
    this.currentIndex = 0,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItemData(
        iconPath: CustomIconsPath.homePath,
        selectedIconPath: CustomIconsPath.homeselectPath,
      ),
      _NavItemData(
        iconPath: CustomIconsPath.heartPath,
        selectedIconPath: CustomIconsPath.heartfilledPath,
      ),
      _NavItemData(
        iconPath: CustomIconsPath.bagPath,
        selectedIconPath: CustomIconsPath.bagfilledPath,
      ),
      _NavItemData(
        iconPath: CustomIconsPath.bellPath,
        selectedIconPath: CustomIconsPath.bellfilledPath,
      ),
    ];

    return SafeArea(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 28.h),
        decoration: BoxDecoration(
          color: ThemeColors.kFontWhiteColor,
          borderRadius: BorderRadius.circular(28.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            final isSelected = index == currentIndex;
            final item = items[index];

            return Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onItemSelected?.call(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 50),
                  margin: EdgeInsets.symmetric(horizontal: 30.w, vertical: 2.h),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomIcons(
                        iconPath: isSelected
                            ? item.selectedIconPath
                            : item.iconPath,
                        size: 24.w,
                        color: isSelected
                            ? ThemeColors.kThemeBrownColor
                            : ThemeColors.kIconColor,
                      ),
                      SizedBox(height: 4.h),
                      if (isSelected)
                        Container(
                          height: 5.h,
                          width: 12.w,
                          decoration: BoxDecoration(
                            color: ThemeColors.kThemeBrownColor,
                            borderRadius: BorderRadius.circular(6.r),
                          ),
                        )
                      else
                        SizedBox(height: 4.h),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _NavItemData {
  final String iconPath;
  final String selectedIconPath;

  _NavItemData({required this.iconPath, required this.selectedIconPath});
}
