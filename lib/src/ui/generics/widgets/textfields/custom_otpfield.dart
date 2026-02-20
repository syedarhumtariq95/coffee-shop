import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../configs/app/fonts_configs.dart';
import '../../../../configs/theme/theme_colors.dart';

class OtpField extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final ValueChanged<String> onChanged;

  const OtpField({
    super.key,
    this.controller,
    this.focusNode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 45.w,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        decoration: InputDecoration(
          counterText: '',
          hintText: '-',
          hintStyle: FontTheme.textTheme.bodyLarge?.copyWith(
            color: ThemeColors.kFontHintColor,
          ),
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: ThemeColors.kTextFieldBorderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(
              color: ThemeColors.kFontHintColorSecondary,
              width: 1.2.w,
            ),
          ),
        ),
        onChanged: onChanged,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      ),
    );
  }
}
