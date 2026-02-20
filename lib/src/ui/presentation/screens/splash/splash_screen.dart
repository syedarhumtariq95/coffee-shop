import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../configs/app/fonts_configs.dart';
import '../../../../configs/dependency_injection/dependency_injection.dart';
import '../../../../configs/images/custom_image.dart';
import '../../../../configs/images/images_path.dart';
import '../../../../configs/router/routes.dart';
import '../../../../configs/router/screen_navigation_service.dart';
import '../../../../configs/texts/texts.dart';
import '../../../../configs/theme/theme_colors.dart';
import '../../../generics/widgets/button/custom_button.dart';
import '../../bloc/authentication/authentication_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      DI.i<AuthenticationBloc>().add(LoginAnonymously());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomImage(
            path: CustomImagesPath.onboardingImagePath,
            height: 2.sh,
            fit: BoxFit.cover,
          ),

          Positioned(
            left: 20.w,
            right: 20.w,
            bottom: 100.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  CustomTexts.fallInLove,
                  style: FontTheme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: ThemeColors.kFontWhiteColor,
                    fontSize: 38.sp,
                  ),
                ),
                Text(
                  CustomTexts.coffeeinblissful,
                  style: FontTheme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: ThemeColors.kFontWhiteColor,
                    fontSize: 38.sp,
                  ),
                ),
                Text(
                  CustomTexts.delight,
                  style: FontTheme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: ThemeColors.kFontWhiteColor,
                    fontSize: 38.sp,
                  ),
                ),

                SizedBox(height: 20.h),

                // SUBTITLE
                Text(
                  CustomTexts.welomeToOur,
                  style: FontTheme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: ThemeColors.kTableBoxShadowColor.withOpacity(0.8),
                    fontSize: 20.sp,
                  ),
                ),
                Text(
                  CustomTexts.everycup,
                  style: FontTheme.textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: ThemeColors.kTableBoxShadowColor.withOpacity(0.8),
                    fontSize: 20.sp,
                  ),
                ),

                SizedBox(height: 28.h),

                // BUTTON
                BlocConsumer<AuthenticationBloc, AuthenticationState>(
                  listener: (context, state) {
                    if (state is AuthenticationSuccess) {
                      ScreenNavigationService.navigationPush(
                        CustomRouter.navbarScreenRouteName,
                        replacement: true,
                      );
                    } else if (state is AuthenticationFailure) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(state.message)));
                    }
                  },
                  builder: (context, state) {
                    if (state is AuthenticationLoading) {
                      return const CircularProgressIndicator(
                        color: Colors.white,
                      );
                    }

                    return CustomButton(
                      text: CustomTexts.startedNow,
                      onPressed: () {
                        DI.i<AuthenticationBloc>().add(LoginAnonymously());
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
