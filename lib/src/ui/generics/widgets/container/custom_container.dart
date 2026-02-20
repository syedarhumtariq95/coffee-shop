import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../configs/app/fonts_configs.dart';
import '../../../../configs/images/custom_image.dart';
import '../../../../configs/router/screen_navigation_service.dart';
import '../../../../configs/texts/custom_text.dart';
import '../../../../configs/texts/texts.dart';
import '../../../../configs/theme/theme_colors.dart';
import '../../../../configs/translation/translation_bloc.dart';
import '../../../models/languages/language.dart';

class CustomContainer extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsetsGeometry? padding;
  final Widget header;
  final CrossAxisAlignment? crossAxisAlignment;
  final bool showAppbar;
  final String? text;

  const CustomContainer({
    super.key,
    required this.children,
    required this.header,
    this.padding,
    this.crossAxisAlignment,
    this.text,
    this.showAppbar = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ThemeColors.kThemeColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 64.h),
          showAppbar
              ? Container(
                  padding: padding ?? EdgeInsets.symmetric(horizontal: 24.w),
                  height: 40.h,
                  child: Stack(
                    children: [
                      BlocBuilder<TranslationBloc, TranslationState>(
                        builder: (context, state) {
                          var direction = LangDirection.ltr;
                          if (state is LocaleUpdated) {
                            direction = state.languageModel.langDirection!;
                          }
                          return Align(
                            alignment: direction == LangDirection.rtl
                                ? Alignment.topRight
                                : Alignment.topLeft,
                            child: IconButton(
                              onPressed: () {
                                ScreenNavigationService.navigationPop();
                              },
                              icon: Icon(
                                Icons.arrow_back_outlined,
                                color: Colors.white,
                              ),
                            ),
                          );
                        },
                      ),
                      Center(
                        child: CustomText(
                          text ?? CustomTexts.foodResult,
                          style: FontTheme.textTheme.headlineSmall?.copyWith(
                            color: ThemeColors.kFontWhiteColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : SizedBox.shrink(),
          header,
          Expanded(
            child: Container(
              width: double.infinity,
              padding: padding ?? EdgeInsets.symmetric(horizontal: 24.w),
              decoration: BoxDecoration(color: Colors.white),
              child: SingleChildScrollView(
                physics: ClampingScrollPhysics(),
                child: Column(
                  crossAxisAlignment:
                      crossAxisAlignment ?? CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: children,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
