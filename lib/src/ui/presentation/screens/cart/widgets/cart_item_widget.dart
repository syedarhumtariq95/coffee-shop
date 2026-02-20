import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/app/fonts_configs.dart';
import '../../../../../configs/icons/icons_path.dart';
import '../../../../../configs/images/custom_image.dart';
import '../../../../../configs/texts/custom_text.dart';
import '../../../../../configs/theme/theme_colors.dart';
import '../../order/widgets/button/counter_button.dart';

class CartItemWidget extends StatefulWidget {
  final String imagePath;
  final String title;
  final String subTitle;
  final String price;
  final VoidCallback onRemove;

  const CartItemWidget({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subTitle,
    required this.price,
    required this.onRemove,
  });

  @override
  State<CartItemWidget> createState() => _CartItemWidgetState();
}

class _CartItemWidgetState extends State<CartItemWidget> {
  int count = 1;

  void increment() => setState(() => count++);
  void decrement() {
    if (count > 1) setState(() => count--);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          // Image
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

          // Title + Subtitle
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

          // Counter + Price + Delete
          Column(
            children: [
              // Price
              CustomText(
                widget.price,
                style: FontTheme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 18.sp,
                  color: ThemeColors.kFontBlackColor,
                ),
              ),
              SizedBox(height: 8.h),

              // Counter Row
              Row(
                children: [
                  CounterButton(
                    iconPath: CustomIconsPath.minusPath,
                    onTap: decrement,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: CustomText(
                      count.toString(),
                      style: FontTheme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 18.sp,
                      ),
                    ),
                  ),
                  CounterButton(
                    iconPath: CustomIconsPath.plusPath,
                    onTap: increment,
                  ),
                ],
              ),

              // Delete Button
              IconButton(
                onPressed: widget.onRemove,
                icon: const Icon(
                  Icons.delete,
                  color: ThemeColors.kErrorRedColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
