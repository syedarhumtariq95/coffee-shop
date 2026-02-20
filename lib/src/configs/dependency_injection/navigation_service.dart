import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../app/fonts_configs.dart';
import '../theme/theme_colors.dart';
import 'dependency_injection.dart';

/// A service for managing navigation and related UI interactions.
///
/// This class provides methods to navigate between screens,
/// run context-safe functions, show custom dialogs, and more.
class NavigationService {
  /// The global key for the navigator.
  ///
  /// This key is used to perform navigation operations.
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  /// Returns the global key for the navigator.
  GlobalKey<NavigatorState> get navigationKey => _navigatorKey;

  /// Returns the current BuildContext from the navigator key.
  ///
  /// This getter can return null if the navigator is not currently in the widget tree.
  BuildContext? get _context => _navigatorKey.currentContext;

  /// The global key for the scaffold.
  ///
  /// This key is used to interact with the scaffold (e.g., showing snack bars).
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  /// Returns the global key for the scaffold.
  GlobalKey<ScaffoldState> get scaffoldKey => _scaffoldKey;

  /// Shows a custom dialog.
  ///
  /// This method displays a custom dialog widget.
  ///
  /// Args:
  ///   dialog: The custom dialog widget to display.
  ///
  /// Returns:
  ///   A Future that completes when the dialog is dismissed.
  Future<dynamic> showCustomDialog(Widget dialog) async {
    return await showDialog(
      context: _navigatorKey.currentContext!,
      builder: (BuildContext context) {
        return dialog;
      },
    );
  }

  void showSnackBar({
    bool hasBottomNavbar = false,
    required String message,
    bool isError = false,
  }) {
    ScaffoldMessenger.of(DI.i<NavigationService>().getContext()!).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: FontTheme.textTheme.bodyLarge?.copyWith(
            color: isError
                ? ThemeColors.kFontWhiteColor
                : ThemeColors.kFontBlackColor,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: isError
            ? ThemeColors.kErrorRedColor
            : ThemeColors.kThemePrimaryColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        margin: hasBottomNavbar
            ? EdgeInsets.only(bottom: 80.h, left: 24.w, right: 24.w)
            : null,
      ),
    );
  }

  /// Runs a function if the BuildContext is available.
  ///
  /// This method checks if a valid BuildContext is available and then executes the provided function.
  /// If the context is null, it prints a debug message.
  ///
  /// Args:
  ///   function: The function to run.
  void runContextSafeFunction(Function function) {
    // Check if the context is not null.
    if (_context != null) {
      // Execute the function.
      function();
    } else {
      // Print a debug message if the context is null.
      debugPrint('Null Context Found');
    }
  }

  /// Returns the current BuildContext.
  ///
  /// This getter can return null if the navigator is not currently in the widget tree.
  BuildContext? getContext() => _context;
}
