import 'package:stylish/core/constants/exports.dart';

/// A utility class that defines all color constants used throughout the
/// Stylish application for both light and dark themes.
///
/// This class follows a singleton-like pattern with a private constructor to
/// prevent instantiation. All colors are defined as static constants for easy
/// access and consistency across the app.
///
/// Colors are organized into logical categories with separate variants for
/// light and dark themes:
/// - Primary and background colors for main UI elements
/// - Utility colors for buttons, forms, and other components
/// - Text colors for various text hierarchy levels
///
/// Each color category has both light and dark theme variants, with dark
/// theme colors suffixed with "Dark" for easy identification.
///
/// Usage:
/// ```dart
/// // Light theme
/// color: AppColors.primary
///
/// // Dark theme
/// color: AppColors.primaryDark
/// ```
class AppColors {
  /// Private constructor to prevent instantiation.
  const AppColors._();

  // ===========================================================================
  // Primary and Secondary Colors (Light)
  // ===========================================================================

  /// The primary brand color used for call-to-action elements, buttons, and
  /// highlights in light theme.
  /// RGB: #F83758 (Red/Pink)
  static const Color primary = Color(0xFFF83758);

  /// The secondary background color, typically used as the main content
  /// background in light theme.
  /// RGB: #FFFFFF (White)
  static const Color secondaryBackground = Color(0xFFFFFFFF);

  /// The tertiary background color, used for subtle background variations
  /// in light theme.
  /// RGB: #FCF3F5 (Light Pink)
  static const Color tertiaryBackground = Color(0xFFFCF3F5);

  // ===========================================================================
  // Primary and Secondary Colors (Dark)
  // ===========================================================================

  /// The primary brand color adjusted for dark theme with increased brightness
  /// for better contrast and visibility.
  /// RGB: #FF4B6A (Bright Red/Pink)
  static const Color primaryDark = Color(0xFFFF4B6A);

  /// The secondary background color for dark theme, serving as the main
  /// content background.
  /// RGB: #0E0E0F (Very Dark Grey)
  static const Color secondaryBackgroundDark = Color(0xFF0E0E0F);

  /// The tertiary background color for dark theme, used for subtle
  /// background variations and elevated surfaces.
  /// RGB: #1A1A1C (Dark Grey)
  static const Color tertiaryBackgroundDark = Color(0xFF1A1A1C);

  // ===========================================================================
  // Utility Colors (Light)
  // ===========================================================================

  /// Deep navy color used for navigation bars and dark text elements
  /// in light theme.
  /// RGB: #17223B (Dark Blue)
  static const Color deepNavy = Color(0xFF17223B);

  /// Light grey color for dividers, borders, and disabled states
  /// in light theme.
  /// RGB: #D1D3D8 (Light Grey)
  static const Color lightGrey = Color(0xFFD1D3D8);

  /// Medium grey color (A0 shade) for secondary UI elements in light theme.
  /// RGB: #A0A0A1 (Medium Grey)
  static const Color greyA0 = Color(0xFFA0A0A1);

  /// Background color for text form fields and input elements in light theme.
  /// RGB: #F3F3F3 (Very Light Grey)
  static const Color textFormBackground = Color(0xFFF3F3F3);

  /// Dark grey color (62 shade) for secondary UI elements and icons
  /// in light theme.
  /// RGB: #626262 (Dark Grey)
  static const Color grey62 = Color(0xFF626262);

  // ===========================================================================
  // Utility Colors (Dark)
  // ===========================================================================

  /// Deep navy color adjusted for dark theme, darker variant for navigation
  /// bars and emphasis elements.
  /// RGB: #0C152A (Darker Navy)
  static const Color deepNavyDark = Color(0xFF0C152A);

  /// Light grey color for dividers, borders, and disabled states in dark theme,
  /// adjusted for proper contrast against dark backgrounds.
  /// RGB: #3A3A3D (Medium Dark Grey)
  static const Color lightGreyDark = Color(0xFF3A3A3D);

  /// Medium grey color (A0 shade) for secondary UI elements in dark theme.
  /// RGB: #8E8E90 (Medium Grey)
  static const Color greyA0Dark = Color(0xFF8E8E90);

  /// Background color for text form fields and input elements in dark theme.
  /// RGB: #2A2A2C (Dark Grey)
  static const Color textFormBackgroundDark = Color(0xFF2A2A2C);

  /// Grey color (62 shade) adjusted for dark theme, used for secondary
  /// UI elements and icons with better visibility.
  /// RGB: #AAAAAA (Light Grey)
  static const Color grey62Dark = Color(0xFFAAAAAA);

  // ===========================================================================
  // Text Colors (Light)
  // ===========================================================================

  /// Primary text color for main body text and headlines in light theme.
  /// RGB: #000000 (Black)
  static const Color primaryText = Color(0xFF000000);

  /// Secondary text color for supporting text with lower visual hierarchy
  /// in light theme.
  /// RGB: #A8A8A9 (Medium Grey)
  static const Color secondaryText = Color(0xFFA8A8A9);

  /// Tertiary text color for disabled text or very subtle information
  /// in light theme.
  /// RGB: #C4C4C4 (Light Grey)
  static const Color tertiaryText = Color(0xFFC4C4C4);

  /// Dark grey text color (57 shade) for emphasis on secondary content
  /// in light theme.
  /// RGB: #575757 (Dark Grey)
  static const Color grey57 = Color(0xFF575757);

  // ===========================================================================
  // Text Colors (Dark)
  // ===========================================================================

  /// Primary text color for main body text and headlines in dark theme.
  /// RGB: #FFFFFF (White)
  static const Color primaryTextDark = Color(0xFFFFFFFF);

  /// Secondary text color for supporting text with lower visual hierarchy
  /// in dark theme.
  /// RGB: #B8B8BB (Light Grey)
  static const Color secondaryTextDark = Color(0xFFB8B8BB);

  /// Tertiary text color for disabled text or very subtle information
  /// in dark theme.
  /// RGB: #6A6A6C (Medium Grey)
  static const Color tertiaryTextDark = Color(0xFF6A6A6C);

  /// Light grey text color (57 shade variant) for emphasis on secondary
  /// content in dark theme.
  /// RGB: #E5E5E5 (Very Light Grey)
  static const Color grey57Dark = Color(0xFFE5E5E5);
}
