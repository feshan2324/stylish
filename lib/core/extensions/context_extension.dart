import 'package:stylish/core/constants/exports.dart';

/// Extension methods on [BuildContext] providing convenient shortcuts to access
/// commonly used services and state throughout the application.
///
/// This extension reduces boilerplate code by offering direct access to theme
/// configuration and navigation state without repetitive method calls. These
/// convenience getters make code more readable and maintainable.
///
/// Usage example:
/// ```dart
/// // Instead of: Theme.of(context)
/// var appTheme = context.theme;
///
/// // Instead of: GoRouterState.of(context)
/// var routerState = context.goRouterState;
/// ```
extension ContextExtension on BuildContext {
  /// Provides convenient access to the current [ThemeData] for the application.
  ///
  /// This getter is a shorthand for [Theme.of(context)], reducing boilerplate
  /// and improving code readability when accessing theme properties like
  /// colors, text styles, and other design system values throughout the app.
  ///
  /// Returns the active [ThemeData] containing all theme configuration
  /// including light/dark mode settings, color schemes, and typography.
  ThemeData get theme => Theme.of(this);

  /// Provides convenient access to the current [GoRouterState] for navigation.
  ///
  /// This getter is a shorthand for [GoRouterState.of(context)], enabling
  /// easier access to routing information such as the current route location,
  /// path parameters, and query parameters without verbose method calls.
  ///
  /// Returns the current [GoRouterState] containing navigation state, route
  /// information, and parameters needed for dynamic navigation decisions.
  GoRouterState get goRouterState => GoRouterState.of(this);

  /// Provides convenient access to the [SplashCubit] instance.
  ///
  /// This getter is a shorthand for [BlocProvider.of<SplashCubit>(context)],
  /// simplifying access to splash screen state management without verbose
  /// BLoC provider lookups.
  ///
  /// Returns the [SplashCubit] instance managing splash screen animations
  /// and navigation logic.
  SplashCubit get splashCubit => read<SplashCubit>();

  /// Provides convenient access to the [WelcomeCubit] instance.
  ///
  /// This getter is a shorthand for [BlocProvider.of<WelcomeCubit>(context)],
  /// simplifying access to welcome/onboarding screen state management without
  /// verbose BLoC provider lookups.
  ///
  /// Returns the [WelcomeCubit] instance managing onboarding pages and
  /// navigation logic.
  WelcomeCubit get welcomeCubit => read<WelcomeCubit>();
}
