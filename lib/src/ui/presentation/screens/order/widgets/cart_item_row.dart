import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/icons/icons_path.dart';
import '../../../../../configs/images/custom_image.dart';
import '../../../../../configs/texts/custom_text.dart';
import '../../../../../configs/theme/theme_colors.dart';
import '../../../../../configs/app/fonts_configs.dart';
import 'button/counter_button.dart';

class CartItemRow extends StatefulWidget {
  final String imagePath;
  final String title;
  final String subTitle;

  const CartItemRow({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subTitle,
  });

  @override
  State<CartItemRow> createState() => _CartItemRowState();
}

class _CartItemRowState extends State<CartItemRow> {
  int count = 1;

  void increment() {
    setState(() => count++);
  }

  void decrement() {
    if (count > 1) {
      setState(() => count--);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14.r),
          child: CustomImage(
            path: widget.imagePath,
            height: 74.h,
            width: 66.w,
            fit: BoxFit.cover,
          ),
        ),

        SizedBox(width: 12.w),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              widget.title,
              style: FontTheme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                color: ThemeColors.kFontBlackColor,
                fontSize: 20.sp,
              ),
            ),
            SizedBox(height: 4.h),
            CustomText(
              widget.subTitle,
              style: FontTheme.textTheme.bodyMedium?.copyWith(
                color: ThemeColors.kThemeGreyColor,
              ),
            ),
          ],
        ),

        const Spacer(),

        Row(
          children: [
            CounterButton(
              iconPath: CustomIconsPath.minusPath,
              onTap: decrement,
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: CustomText(
                count.toString(),
                style: FontTheme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 18.sp,
                ),
              ),
            ),

            CounterButton(iconPath: CustomIconsPath.plusPath, onTap: increment),
          ],
        ),
      ],
    );
  }
}
