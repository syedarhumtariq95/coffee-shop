import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../configs/app/fonts_configs.dart';
import '../../../../../configs/theme/theme_colors.dart';

class CustomSearchField extends StatelessWidget {
  final String? placeholder;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final double? width;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool enabled;
  final void Function()? onTap;
  final FocusNode? focusNode;
  final String? Function(String?)? validator;
  final Widget Function(BuildContext, String)? errorBuilder;
  final void Function(String)? onChanged;

  const CustomSearchField({
    super.key,
    this.placeholder,
    this.controller,
    this.keyboardType,
    this.width,
    this.prefixIcon,
    this.suffixIcon,
    this.enabled = true,
    this.onTap,
    this.focusNode,
    this.validator,
    this.errorBuilder,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: double.infinity, minHeight: 68.h),
      child: Container(
        decoration: BoxDecoration(
          color: ThemeColors.kThemeGreySearchColor,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          enabled: enabled,
          style: FontTheme.textTheme.bodyLarge,
          onTap: onTap,
          focusNode: focusNode,
          validator: validator,
          errorBuilder: errorBuilder,
          decoration: InputDecoration(
            border: InputBorder.none,
            isDense: true,
            contentPadding: EdgeInsets.only(top: 16.h),
            hintText: placeholder,
            hintStyle: FontTheme.textTheme.bodyLarge?.copyWith(
              color: ThemeColors.kFontHintColor,
              fontWeight: FontWeight.w500,
              fontSize: 18.sp,
            ),

            suffixIcon: suffixIcon,
            prefixIcon: Padding(
              padding: EdgeInsets.only(right: 4.w, left: 22.w, top: 14.h),
              child: prefixIcon,
            ),
            prefixIconConstraints: BoxConstraints(
              minWidth: 20.w,
              minHeight: 20.h,
            ),
            suffixIconConstraints: BoxConstraints(
              minWidth: 40.w,
              minHeight: 40.h,
            ),
          ),
        ),
      ),
    );
  }
}
