import 'package:coffee_shop_ui/src/ui/presentation/screens/cart/cart_screen.dart';
import 'package:coffee_shop_ui/src/ui/presentation/screens/delivery/delivery_screen.dart';
import 'package:coffee_shop_ui/src/ui/presentation/screens/order/order_screen.dart';
import 'package:flutter/material.dart';

import '../../ui/presentation/screens/detail/detail_screen.dart';
import '../../ui/presentation/screens/home/home_screen.dart';
import '../../ui/presentation/screens/navbar/navbar_screen.dart';
import '../../ui/presentation/screens/splash/splash_screen.dart';

/// A class for managing the application's routes.
///
/// This class defines the route names and their corresponding widgets,
/// allowing for centralized management of the navigation system.
class CustomRouter {
  /// Private constructor to prevent instantiation.
  CustomRouter._();

  // Feature: Onboarding routes
  static const String splashScreenRouteName = '/splashScreen';
  static const String onboardingScreenRouteName = '/onboardingScreen';
  static const String homeScreenRouteName = '/homeScreen';
  static const String navbarScreenRouteName = '/navbarScreen';
  static const String detailScreenRouteName = '/detailScreen';
  static const String orderScreenRouteName = '/orderScreen';
  static const String deliveryScreenRouteName = '/deliveryScreen';
  static const String cartScreenRouteName = '/cartScreen';

  /// A map of route names to their corresponding widget builders.
  ///
  /// This map defines the routes and the widgets that should be displayed
  /// when navigating to those routes.
  static final Map<String, Widget Function(BuildContext)> routes = {
    splashScreenRouteName: (BuildContext context) => SplashScreen(),
    homeScreenRouteName: (BuildContext context) => HomeScreen(),
    onboardingScreenRouteName: (BuildContext context) => Container(),
    navbarScreenRouteName: (BuildContext context) => NavbarScreen(),
    detailScreenRouteName: (BuildContext context) => DetailScreen(),

    orderScreenRouteName: (BuildContext context) => OrderScreen(),
    deliveryScreenRouteName: (BuildContext context) => DeliveryScreen(),
    cartScreenRouteName: (BuildContext context) => CartScreen(),
  };
}
