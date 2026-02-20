import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../configs/app/fonts_configs.dart';
import '../../../../configs/texts/custom_text.dart';
import '../../../../configs/theme/theme_colors.dart';

class CustomTextField extends StatelessWidget {
  final String label;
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

  const CustomTextField({
    super.key,
    required this.label,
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
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: width ?? 1.2.sw, minHeight: 48.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: 6.h),
            child: CustomText(
              label,
              style: FontTheme.textTheme.bodyMedium?.copyWith(
                color: ThemeColors.kFontHintColorSecondary,
              ),
            ),
          ),

          /// Text Field
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            enabled: enabled,
            style: FontTheme.textTheme.bodyLarge,
            onTap: onTap,
            focusNode: focusNode,
            validator: validator,
            errorBuilder: errorBuilder,
            decoration: InputDecoration(
              errorStyle: FontTheme.textTheme.bodyMedium?.copyWith(
                color: ThemeColors.kErrorRedColor,
              ),
              errorMaxLines: 3,
              isDense: true,
              contentPadding: EdgeInsets.symmetric(
                vertical: 12.h,
                horizontal: 12.w,
              ),
              hintText: placeholder,
              hintStyle: FontTheme.textTheme.bodyLarge?.copyWith(
                color: ThemeColors.kFontHintColor,
              ),
              enabledBorder: generalBorder(),
              errorBorder: generalBorder(),
              focusedErrorBorder: generalBorder(),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(
                  color: ThemeColors.kFontHintColorSecondary,
                  width: 1.2.w,
                ),
              ),
              prefixIcon: prefixIcon,
              suffixIcon: Padding(
                padding: EdgeInsets.only(right: 22.w, left: 22.w),
                child: suffixIcon,
              ),
              prefixIconConstraints: BoxConstraints(
                minWidth: 40.w,
                minHeight: 40.w,
              ),
              suffixIconConstraints: BoxConstraints(
                minWidth: 40.w,
                minHeight: 40.w,
              ),
            ),
          ),
        ],
      ),
    );
  }

  OutlineInputBorder generalBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10.r),
      borderSide: BorderSide(color: ThemeColors.kTextFieldBorderColor),
    );
  }

  static String? generalValidator(String? value, String errorMessage) {
    if (value == null || value.isEmpty) {
      return errorMessage;
    }
    return null;
  }

  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter an email address.';
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
      return 'Please enter a valid email address.';
    }
    return null; // Return null if the input is valid
  }
}
