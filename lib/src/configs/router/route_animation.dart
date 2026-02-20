import 'package:flutter/material.dart';

/// A utility class for creating custom route transitions.
///
/// This class provides a static method for creating a simple fade
/// transition between routes.
class Routes {
  /// Creates a fade transition between routes.
  ///
  /// Args:
  ///   settings: The route settings.
  ///   page: A [WidgetBuilder] function that builds the page widget.
  ///   duration: The duration of the transition animation in milliseconds.
  ///             Defaults to 300 milliseconds.
  ///
  /// Returns:
  ///   A [Route] with the fade transition.
  static Route<T> fade<T>(
    RouteSettings settings,
    WidgetBuilder page, {
    int duration = 300,
  }) {
    return PageRouteBuilder<T>(
      settings: settings,
      transitionDuration: Duration(milliseconds: duration),
      pageBuilder: (context, animation, secondaryAnimation) => page(context),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  }
}
