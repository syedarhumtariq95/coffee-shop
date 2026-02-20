import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/theme_colors.dart';

class FontsConfigs {
  FontsConfigs._();

  //Font family names
  static const String aclonicaFonts = 'Aclonica';
  static const String poppinsFonts = 'Poppins';
}

class FontTheme {
  FontTheme._();

  //TextTheme configurations
  static TextTheme get textTheme => TextTheme(
    displayLarge: TextStyle(
      fontFamily: FontsConfigs.aclonicaFonts,
      fontSize: 32.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),
    displayMedium: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 30.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),
    displaySmall: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 28.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),

    headlineLarge: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 26.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),
    headlineMedium: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 24.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),
    headlineSmall: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 22.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),

    titleLarge: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 20.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),
    titleMedium: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 18.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),
    titleSmall: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 16.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),

    bodyLarge: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 14.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),
    bodyMedium: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 12.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),
    bodySmall: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 10.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),

    labelLarge: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 8.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),
    labelMedium: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 6.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),
    labelSmall: TextStyle(
      fontFamily: FontsConfigs.poppinsFonts,
      fontSize: 4.0.sp,
      fontWeight: FontWeight.normal,
      color: ThemeColors.kTextDefaultColor,
    ),
  );
}

// class FontSizeConfig {
//   FontSizeConfig._();
//
//   static fontSize16() {
//     return FontTheme().textTheme.bodyMedium?.copyWith(fontSize: 16.0);
//   }
// }
