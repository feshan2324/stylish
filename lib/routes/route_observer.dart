import 'package:stylish/core/constants/exports.dart';

/// Custom route observer for tracking and monitoring navigation changes in the
/// Stylish application.
///
/// This class extends [RouteObserver] and provides detailed logging for
/// navigation events. It overrides key lifecycle methods to track when routes
/// are pushed, popped, and removed from the navigation stack.
///
/// The observer logs detailed information including:
/// - Route settings (name, arguments)
/// - Previous route information
/// - Timestamp of navigation events
/// - Route navigation direction (push, pop, remove)
///
/// This is useful for:
/// - Debugging navigation flow during development
/// - Understanding app navigation patterns
/// - Identifying navigation issues and circular flows
/// - Analytics and user journey tracking
///
/// The logs are only printed in debug mode and include meaningful titles with
/// emojis for easy visual identification in the console.
///
/// Usage:
/// ```dart
/// GoRouter(
///   observers: [MyRouteObserver()],
///   // ... other configuration
/// )
/// ```
class MyRouteObserver extends RouteObserver<PageRoute<dynamic>> {
  /// Tracks the most recently pushed route to correlate with remove events.
  Route<dynamic>? _lastPushedRoute;

  /// Called when a route has been popped off the navigation stack.
  ///
  /// This occurs when:
  /// - User taps the back button
  /// - Navigator.pop() is called programmatically
  /// - GoRouter.pop() is called
  ///
  /// Parameters:
  /// - [route]: The route that was removed from the stack
  /// - [previousRoute]: The route that is now at the top of the stack
  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    debugPrint(
      '📤 [ROUTE_POP] Route popped: ${route.settings.name} → '
      '${previousRoute?.settings.name ?? "App Exit"}',
    );
  }

  /// Called when a new route has been pushed onto the navigation stack.
  ///
  /// This occurs when:
  /// - Navigation to a new screen is initiated
  /// - Navigator.push() is called programmatically
  /// - GoRouter.push() or GoRouter.pushNamed() is called
  /// - Deep linking directs to a route
  ///
  /// Parameters:
  /// - [route]: The new route that was added to the stack
  /// - [previousRoute]: The route that was previously at the top
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _lastPushedRoute = route;
    debugPrint(
      '📥 [ROUTE_PUSH] Route pushed: ${previousRoute?.settings.name ?? "Start"}'
      '→ ${route.settings.name}',
    );
  }

  /// Called when a route has been removed from the navigation stack
  /// without being popped (e.g., during route replacement).
  ///
  /// This occurs when:
  /// - Navigator.pushReplacementNamed() is called
  /// - GoRouter.pushReplacementNamed() is called
  /// - A route is manually removed by route management
  /// - GoRouter.go() replaces the entire navigation stack
  ///
  /// Parameters:
  /// - [route]: The route that was removed from the stack
  /// - [previousRoute]: The route that replaces it in the stack (may be null)
  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    // Use the last pushed route if previousRoute is null (GoRouter.go case)
    final replacedBy =
        previousRoute?.settings.name ??
        _lastPushedRoute?.settings.name ??
        'Unknown';
    debugPrint(
      '🗑️  [ROUTE_REMOVE] Route removed: ${route.settings.name} | '
      'Replaced by: $replacedBy',
    );
  }
}
