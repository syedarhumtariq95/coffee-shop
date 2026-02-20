import 'package:coffee_shop_ui/src/ui/presentation/bloc/authentication/authentication_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../ui/presentation/bloc/listing/listing_bloc.dart';
import '../../ui/presentation/bloc/listingDetail/listing_detail_bloc.dart';
import '../theme/themes/themes_model/theme_bloc/theme_bloc.dart';
import '../translation/translation_bloc.dart';
import 'navigation_service.dart';

/// A service locator class for managing dependencies using `GetIt`.
///
/// This class provides a way to register and retrieve dependencies
/// throughout the application.
class DI {
  /// The `GetIt` instance used for dependency injection.
  static GetIt i = GetIt.I;

  /// Initializes the dependency injection container.
  ///
  /// This method registers various services and BLoCs as lazy singletons,
  /// meaning they will be created only when they are first accessed.
  static void init() {
    i.registerLazySingleton(() => NavigationService());
    i.registerLazySingleton(() => ThemeBloc());
    i.registerLazySingleton(() => TranslationBloc());
    i.registerLazySingleton(() => AuthenticationBloc());
    i.registerLazySingleton(() => ListingBloc());
    i.registerLazySingleton(() => ListingDetailBloc());
  }
}
