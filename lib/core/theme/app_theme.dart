import 'dart:ui';

import 'package:stylish/core/constants/exports.dart';

/// A utility class that defines and manages theme configurations for the
/// Stylish application.
///
/// This class provides centralized theme definitions including light and dark
/// themes with consistent styling for all Material Design components.
/// It follows a singleton-like pattern with a private constructor to prevent
/// instantiation.
///
/// The theme configuration includes:
/// - Light and dark theme definitions using Material 3 design system
/// - Color schemes mapping semantic colors to the app's color palette
/// - Input decoration theme for text form fields and input controls
/// - Elevated button theme for consistent button styling
/// - Typography configuration for text hierarchy
///
/// Usage example:
/// ```dart
/// MaterialApp(
///   theme: AppTheme.lightTheme,
///   darkTheme: AppTheme.darkTheme,
/// );
/// ```
class AppTheme {
  // Private constructor to prevent instantiation
  const AppTheme._();

  /// ValueNotifier that tracks whether dark mode is currently enabled.
  ///
  /// This notifier is initialized to the system's current brightness setting,
  /// allowing the app to respect the device's theme preference automatically.
  /// By using ValueNotifier, widgets can listen to theme changes and rebuild
  /// when the theme is toggled, enabling dynamic theme switching at runtime.
  ///
  /// The notifier detects the platform brightness using PlatformDispatcher.
  /// If the system is in dark mode, isDarkMode is initialized to true;
  /// otherwise, it defaults to false for light mode.
  ///
  /// Usage example:
  /// ```dart
  /// ValueListenableBuilder<bool>(
  ///   valueListenable: AppTheme.isDarkMode,
  ///   builder: (context, isDark, child) {
  ///     return MaterialApp(
  ///       theme: isDark ? AppTheme.darkTheme : AppTheme.lightTheme,
  ///     );
  ///   },
  /// );
  /// ```
  static final ValueNotifier<bool> isDarkMode = ValueNotifier<bool>(
    PlatformDispatcher.instance.platformBrightness == Brightness.dark,
  );

  /// Light theme configuration for the Stylish application.
  ///
  /// This theme uses Material 3 design system and defines:
  /// - Primary color for brand elements and call-to-action components
  /// - Surface and secondary colors for backgrounds
  /// - Text colors for various text hierarchy levels
  /// - Custom styling for input fields and buttons
  /// - Complete typography configuration
  ///
  /// Applied automatically when the system is in light mode or when explicitly
  /// set in the MaterialApp configuration.
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      outline: AppColors.lightGrey,
      onPrimary: AppColors.greyA0,
      secondary: AppColors.primaryText,
    ),

    scaffoldBackgroundColor: AppColors.secondaryBackground,

    textTheme: AppTypography.textTheme,

    inputDecorationTheme: _inputDecorationTheme,

    elevatedButtonTheme: _elevatedButtonTheme,

    // SnackBar theme for the light theme. Matches elevated button / input
    // decoration styling to provide a consistent appearance for transient
    // messages across the app.
    snackBarTheme: _lightSnackBarTheme,
  );

  /// Dark theme configuration for the Stylish application.
  ///
  /// This theme uses Material 3 design system and provides a dark mode variant.
  /// Currently uses the same color scheme as the light theme but can be
  /// customized independently to provide optimal contrast and visual comfort
  /// in low-light environments.
  ///
  /// Applied automatically when the system is in dark mode or when explicitly
  /// set in the MaterialApp configuration.
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,

    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryDark,
      outline: AppColors.lightGreyDark,
      onPrimary: AppColors.greyA0Dark,
      secondary: AppColors.primaryTextDark,
    ),

    scaffoldBackgroundColor: AppColors.secondaryBackgroundDark,

    textTheme: AppTypography.textTheme,

    inputDecorationTheme: _inputDecorationTheme,

    elevatedButtonTheme: _elevatedButtonTheme,

    // SnackBar theme for the dark theme. Keep styling consistent but tuned
    // for darker backgrounds and accessibility.
    snackBarTheme: _darkSnackBarTheme,
  );
}

/// Input decoration theme defining the consistent styling for all text input
/// fields and form controls throughout the application.
///
/// This theme configuration provides:
/// - Light grey background fill color for input fields
/// - Rounded border radius (8dp) for modern appearance
/// - Light grey border for enabled state
/// - Primary color border for focused state
/// - Tertiary text color for hint text
///
/// Applied automatically to all InputDecoration instances unless overridden.
final InputDecorationTheme _inputDecorationTheme = InputDecorationTheme(
  filled: true,
  fillColor: AppColors.textFormBackground,

  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: const BorderSide(color: AppColors.lightGrey),
  ),

  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: const BorderSide(color: AppColors.lightGrey),
  ),

  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: const BorderSide(color: AppColors.primary),
  ),

  hintStyle: const TextStyle(color: AppColors.tertiaryText),
);

/// Elevated button theme defining the consistent styling for all elevated
/// buttons throughout the application.
///
/// This theme configuration provides:
/// - Primary color background for call-to-action emphasis
/// - White/secondary background foreground color for text and icons
/// - Rounded rectangle shape (10dp border radius) for modern appearance
///
/// Applied automatically to all ElevatedButton instances unless overridden.
final ElevatedButtonThemeData _elevatedButtonTheme = ElevatedButtonThemeData(
  style: ElevatedButton.styleFrom(
    backgroundColor: AppColors.primary,
    foregroundColor: AppColors.secondaryBackground,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  ),
);

/// SnackBar theme for the light theme variant.
///
/// Uses the app's primary color as the background and secondaryBackground
/// as the foreground content color to match the elevated button styling.
final SnackBarThemeData _lightSnackBarTheme = SnackBarThemeData(
  behavior: SnackBarBehavior.fixed,
  backgroundColor: AppColors.primary,
  contentTextStyle: const TextStyle(color: AppColors.secondaryBackground),
  actionTextColor: AppColors.secondaryBackground,
  elevation: 6,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
);

/// SnackBar theme for the dark theme variant.
///
/// Uses a high-contrast background to ensure readability in dark mode while
/// keeping brand consistency.
final SnackBarThemeData _darkSnackBarTheme = SnackBarThemeData(
  behavior: SnackBarBehavior.fixed,
  backgroundColor: AppColors.primary,
  contentTextStyle: const TextStyle(color: AppColors.secondaryBackground),
  actionTextColor: AppColors.secondaryBackground,
  elevation: 6,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
);
