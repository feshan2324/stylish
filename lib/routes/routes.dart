import 'package:stylish/core/constants/exports.dart';

/// Extension for providing routing-related functionality to the [Pages] enum.
///
/// [AppPageExtension] extends the [Pages] enum with convenient getters that
/// provide route paths, screen names, and screen titles for each page in the
/// application. This extension centralizes route configuration and makes it
/// easy to access route-related information in a type-safe manner.
///
/// The extension provides three main getters:
/// - [screenPath]: Returns the route path used for navigation (e.g., '/splash')
/// - [screenName]: Returns an uppercase identifier for the screen
/// (e.g., 'SPLASH')
/// - [screenTitle]: Returns a human-readable title for the screen
/// (e.g., 'Splash')
///
/// **Benefits:**
/// - Type-safe route management via enum-based approach
/// - Centralized route configuration for easy maintenance
/// - Consistent naming and path conventions across the app
/// - Eliminates hardcoded string literals throughout the codebase
/// - Easy to extend when adding new pages to the application
///
/// **Usage example:**
/// ```dart
/// // Get route path for navigation
/// final path = Pages.splash.screenPath; // '/splash'
///
/// // Get screen name for logging or analytics
/// final name = Pages.welcome.screenName; // 'WELCOME'
///
/// // Get display title for UI elements
/// final title = Pages.splash.screenTitle; // 'Splash'
///
/// // Use with GoRouter
/// context.go(Pages.splash.screenPath);
/// ```
///
/// **Route Configuration:**
/// All routes should be defined here to maintain a single source of truth for
/// navigation paths throughout the application. When adding a new page:
/// 1. Add the page to the [Pages] enum in `pages.dart`
/// 2. Update this extension with the corresponding path, name, and title
/// 3. Configure the route in [AppRouter] with the route builder
extension AppPageExtension on Pages {
  /// Returns the route path for navigation associated with this page.
  ///
  /// The path is a string that represents the location of the page in the
  /// navigation hierarchy. All paths start with a forward slash (/) following
  /// GoRouter conventions for absolute paths.
  ///
  /// These paths are used with GoRouter for declarative navigation:
  /// ```dart
  /// context.go(Pages.splash.screenPath); // Navigate to '/splash'
  /// context.push(Pages.welcome.screenPath); // Push '/welcome'
  /// ```
  ///
  /// Returns a [String] representing the absolute route path for this page.
  String get screenPath {
    switch (this) {
      case Pages.splash:
        return '/splash';
      case Pages.welcome:
        return '/welcome';
    }
  }

  /// Returns an uppercase identifier for this screen.
  ///
  /// The screen name is primarily used for:
  /// - Logging and debugging to track navigation events
  /// - Analytics events to identify which screen users are viewing
  /// - Error reporting to provide context about where errors occurred
  /// - Internal identification in navigation observers
  ///
  /// The name is always in SCREAMING_SNAKE_CASE for consistency and easy
  /// identification in logs and analytics dashboards.
  ///
  /// Usage example:
  /// ```dart
  /// print('Navigated to: ${Pages.splash.screenName}'); // 'SPLASH'
  /// analytics.logScreenView(screenName: Pages.welcome.screenName);
  /// ```
  ///
  /// Returns a [String] representing the uppercase screen identifier.
  String get screenName {
    switch (this) {
      case Pages.splash:
        return 'SPLASH';
      case Pages.welcome:
        return 'WELCOME';
    }
  }

  /// Returns a human-readable title for this screen.
  ///
  /// The screen title is used for:
  /// - AppBar titles to display the current page name to users
  /// - Breadcrumb navigation showing the user's location in the app
  /// - Documentation and developer references
  /// - Accessibility labels for screen readers
  ///
  /// The title uses proper capitalization (Title Case) to be user-friendly
  /// and suitable for display in UI elements.
  ///
  /// Usage example:
  /// ```dart
  /// AppBar(
  ///   title: Text(Pages.splash.screenTitle), // 'Splash'
  /// )
  /// ```
  ///
  /// Returns a [String] representing the human-readable screen title.
  String get screenTitle {
    switch (this) {
      case Pages.splash:
        return 'Splash';
      case Pages.welcome:
        return 'Welcome';
    }
  }
}
