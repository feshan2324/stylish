import 'package:stylish/core/constants/exports.dart';

/// Application router for handling navigation using the GoRouter library.
///
/// This class serves as the central router configuration for the entire Stylish
/// application. It provides a singleton GoRouter instance that manages all
/// navigation, routing, and deep linking throughout the app.
///
/// The router includes:
/// - Type-safe navigation using named routes from the Pages enum
/// - Global navigator key for accessing navigation state
/// - Custom route observer for tracking navigation events
/// - Debug logging for route transitions
/// - BLoC integration for state management on route transitions
/// - Centralized route definitions for all app screens
///
/// Navigation features:
/// - Named route navigation: Prevents hardcoded route strings
/// - Deep linking support: URLs automatically map to screens
/// - State restoration: Maintains navigation history on app lifecycle events
/// - Route observers: Tracks route changes for analytics or cleanup
/// - Middleware ready: Can be extended with guards and redirects
///
/// Usage example:
/// ```dart
/// MaterialApp.router(
///   routerConfig: AppRouter.router,
///   theme: AppTheme.lightTheme,
///   darkTheme: AppTheme.darkTheme,
///   themeMode: ThemeMode.system,
/// );
/// ```
class AppRouter {
  /// Private constructor to prevent instantiation.
  ///
  /// This class uses static members exclusively and follows a singleton-like
  /// pattern, making instantiation unnecessary and preventing accidental
  /// creation of multiple router instances.
  const AppRouter._();

  /// Global navigator key for accessing the root navigator state.
  ///
  /// This key provides programmatic access to the navigator from anywhere
  /// in the app without passing context. Useful for:
  /// - Showing dialogs or modals from BLoCs
  /// - Handling deep links from notifications
  /// - Implementing app-wide navigation flows
  ///
  /// The debugLabel helps identify this navigator in the widget tree during
  /// debugging and development.
  static final _rootNavigator = GlobalKey<NavigatorState>(debugLabel: 'root');

  /// The initial location where the app starts when first launched.
  ///
  /// This is set to the Splash screen path, which serves as the entry point
  /// for the application. The splash screen typically handles:
  /// - App initialization and setup
  /// - Authentication checks
  /// - Navigation to appropriate screen based on app state
  ///
  /// Using Pages.splash.screenPath ensures type-safe access to the route path.
  static final String _initialLocation = Pages.splash.screenPath;

  /// The singleton GoRouter instance for the Stylish application.
  ///
  /// This router is configured with:
  /// - debugLogDiagnostics: Enabled for development debugging
  /// - navigatorKey: Global access to navigator state
  /// - initialLocation: Splash screen as entry point
  /// - observers: Route observer for tracking navigation
  /// - routes: Complete list of all application routes
  ///
  /// The router automatically handles:
  /// - Deep linking and URL parsing
  /// - Back button behavior
  /// - Route transitions and animations
  /// - Navigation state management
  static final GoRouter _router = GoRouter(
    debugLogDiagnostics: true,
    navigatorKey: _rootNavigator,
    initialLocation: _initialLocation,
    observers: [MyRouteObserver()],

    /// List of all routes defined for the application.
    ///
    /// Each GoRoute maps a URL path to a screen widget. Routes are organized
    /// by user flow and include BLoC providers for state management.
    /// New routes should be added here following the existing pattern:
    ///
    /// ```dart
    /// GoRoute(
    ///   path: PAGES.homePage.screenPath,
    ///   name: PAGES.homePage.screenName,
    ///   builder: (context, state) => BlocProvider(
    ///     create: (context) => sl<HomeCubit>(),
    ///     child: const HomePage(),
    ///   ),
    /// ),
    /// ```
    routes: [
      /// Splash screen route - Entry point for app initialization.
      ///
      /// This route displays the SplashPage with SplashCubit for managing
      /// splash screen state, authentication checks, and app initialization.
      GoRoute(
        path: Pages.splash.screenPath,
        name: Pages.splash.screenName,

        /// Builder function that creates the Splash screen with BLoC provider.
        ///
        /// The BlocProvider wraps the SplashPage widget and provides the
        /// SplashCubit instance retrieved from the service locator (sl).
        /// This ensures state management is available from the screen's
        /// initialization.
        builder: (context, state) => BlocProvider(
          create: (context) => sl<SplashCubit>(),
          child: const SplashPage(),
        ),
      ),

      /// Welcome screen route - Introduces app features to new users.
      ///
      /// This route displays the WelcomePage with WelcomeCubit for managing
      /// welcome screen state, onboarding flow, and navigation logic.
      GoRoute(
        path: Pages.welcome.screenPath,
        name: Pages.welcome.screenName,

        /// Builder function that creates the Welcome screen with BLoC provider.
        ///
        /// The BlocProvider wraps the WelcomePage widget and provides the
        /// WelcomeCubit instance retrieved from the service locator (sl).
        builder: (context, state) => BlocProvider(
          create: (context) => sl<WelcomeCubit>(),
          child: const WelcomePage(),
        ),
      ),

      // =====================================================================
      // Additional Routes
      // =====================================================================
      // Add more routes here as screens are implemented, following the pattern
      // above with appropriate Cubits and Pages enum values.
    ],
  );

  /// Provides access to the configured GoRouter instance.
  ///
  /// Use this getter to access the router from anywhere in the application.
  /// Typically used in MaterialApp.router or GoRouter.of(context).
  ///
  /// Example:
  /// ```dart
  /// // In MaterialApp
  /// MaterialApp.router(routerConfig: AppRouter.router);
  ///
  /// // Navigate programmatically
  /// AppRouter.router.pushNamed(PAGES.homePage.screenName);
  /// ```
  static GoRouter get router => _router;
}
