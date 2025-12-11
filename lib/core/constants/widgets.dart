import 'package:stylish/core/constants/exports.dart';

/// A utility class that provides reusable custom widgets and UI helper methods
/// for consistent widget composition across the Stylish application.
///
/// This class encapsulates commonly used widget patterns and builders to reduce
/// code duplication and maintain visual consistency throughout the app.
/// It follows a singleton-like pattern with a private constructor to prevent
/// instantiation.
///
/// Provided widgets and helpers include:
/// - Custom SnackBar display with standardized theming and behavior
///
/// Usage example:
/// ```dart
/// AppWidgets.customSnackBar(
///   context: context,
///   text: 'Action completed successfully',
/// );
/// ```
class AppWidgets {
  // Private constructor to prevent instantiation
  const AppWidgets._();

  /// Displays a custom SnackBar using the app's standardized theme
  /// configuration.
  ///
  /// This helper method shows a transient message to the user by creating and
  /// displaying a SnackBar with the app's predefined theme styling (colors,
  /// elevation, border radius, etc.).
  ///
  /// The method automatically removes any currently visible SnackBar before
  /// showing the new one, ensuring only a single SnackBar is displayed
  /// at a time.
  /// The returned `ScaffoldFeatureController` allows further interaction with
  /// the SnackBar if needed (e.g., programmatically dismissing it).
  ///
  /// Parameters:
  ///   - [context]: The build context used to access the ScaffoldMessenger.
  ///   - [text]: The text message to display in the SnackBar.
  ///   - [duration]: How long the SnackBar remains visible before
  /// auto-dismissing.
  ///     Defaults to 4 seconds. Can be overridden per call.
  ///
  /// Returns:
  ///   A `ScaffoldFeatureController<SnackBar, SnackBarClosedReason>` that
  ///   provides access to the displayed SnackBar for advanced control.
  ///
  /// Usage example:
  /// ```dart
  /// AppWidgets.customSnackBar(
  ///   context: context,
  ///   text: 'Item saved',
  ///   duration: Duration(seconds: 5),
  /// );
  /// ```
  ///
  /// Note: This method applies the app's configured SnackBar theme
  /// (light or dark variant based on the current theme). The styling includes
  /// primary color background, secondary background text color, and rounded
  /// borders for a modern appearance. Users can dismiss the SnackBar manually
  /// via the close icon or wait for the duration to expire.
  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason>
  customSnackBar({
    required BuildContext context,
    required String text,
    Duration duration = const Duration(seconds: 4),
  }) {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(text),
        showCloseIcon: true,
        actionOverflowThreshold: 1,
        duration: duration,
      ),
    );
  }
}
