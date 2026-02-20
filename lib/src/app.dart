import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../l10n/app_localizations.dart';
import 'configs/bloc/bloc_initializer.dart';
import 'configs/dependency_injection/dependency_injection.dart';
import 'configs/dependency_injection/navigation_service.dart';
import 'configs/router/responsive_framework_helper.dart';
import 'configs/router/route_animation.dart';
import 'configs/router/routes.dart';
import 'configs/theme/theme_config.dart';
import 'configs/theme/themes/themes_view_model/theme_bloc_builder_wrapper.dart';
import 'configs/theme/themes/themes_view_model/theme_bloc_helper.dart';
import 'ui/generics/widgets/focus_handler/focus_handle_wrapper.dart';
import 'configs/router/conditional_route.dart';

/// The root widget of the application.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final responsiveHelper = ResponsiveFrameworkHelper();

    return BlocInitializer(
      child: FocusHandler(
        child: MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: const TextScaler.linear(1)),
          child: ScreenUtilInit(
            designSize: const Size(430, 932),
            // designSize: MediaQuery.of(context).size,
            minTextAdapt: true,
            useInheritedMediaQuery: true,
            builder: (context, _) {
              return ThemeBuilderWrapper(
                child: MaterialApp(
                  debugShowCheckedModeBanner: false,
                  navigatorKey: DI.i<NavigationService>().navigationKey,

                  // 🌍 Localization
                  supportedLocales: _supportedLocales,
                  localizationsDelegates: _localizationDelegates,
                  locale: const Locale('en'),

                  // 🎨 Theming
                  theme: AppThemeConfig().getThemeData(
                    ThemeBlocHelper.getCurrentThemeFlavor(context),
                  ),

                  // 📱 Responsive builder
                  builder: (context, child) =>
                      responsiveHelper.responsiveBreakpointsBuilder(child!),

                  // 🚀 Routing
                  initialRoute: CustomRouter.splashScreenRouteName,
                  onGenerateRoute: (settings) => Routes.fade(
                    settings,
                    (context) => ConditionalRouteWidget(
                      routes: CustomRouter.routes.keys.toList(),
                      builder: (context, child) => responsiveHelper
                          .responsiveFrameworkMaxWidthBox(context, child!),
                      child: responsiveHelper.bouncingScrollWrapperBuilder(
                        context,
                        settings,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  /// 🌍 Supported locales
  List<Locale> get _supportedLocales => const [
    Locale('en'),
    Locale('ur'),
    Locale('ar'),
    Locale('de'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('pt'),
    Locale('he'),
  ];

  /// 📦 Localization delegates
  List<LocalizationsDelegate<dynamic>> get _localizationDelegates => const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];
}
