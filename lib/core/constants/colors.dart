import 'package:stylish/core/constants/exports.dart';

/// A utility class that defines all color constants used throughout the
/// Stylish application.
///
/// This class follows a singleton-like pattern with a private constructor to
/// prevent instantiation. All colors are defined as static constants for easy
/// access and consistency across the app.
///
/// Colors are organized into logical categories:
/// - Primary and background colors for main UI elements
/// - Text colors for various text hierarchy levels
/// - Utility colors for buttons, forms, and other components
class AppColors {
  // Private constructor to prevent instantiation
  const AppColors._();

  // ===========================================================================
  // Primary and Secondary Colors
  // ===========================================================================

  /// The primary brand color used for call-to-action elements, buttons, and
  /// highlights.
  /// RGB: #F83758 (Red/Pink)
  static const Color primary = Color(0xFFF83758);

  /// The secondary background color, typically used as the main content
  /// background.
  /// RGB: #FFFFFF (White)
  static const Color secondaryBackground = Color(0xFFFFFFFF);

  /// The tertiary background color, used for subtle background variations.
  /// RGB: #FCF3F5 (Light Pink)
  static const Color tertiaryBackground = Color(0xFFFCF3F5);

  // ===========================================================================
  // Utility Colors
  // ===========================================================================

  /// Deep navy color used for navigation bars and dark text elements.
  /// RGB: #17223B (Dark Blue)
  static const Color deepNavy = Color(0xFF17223B);

  /// Light grey color for dividers, borders, and disabled states.
  /// RGB: #D1D3D8 (Light Grey)
  static const Color lightGrey = Color(0xFFD1D3D8);

  /// Medium grey color (A0 shade) for secondary UI elements.
  /// RGB: #A0A0A1 (Medium Grey)
  static const Color greyA0 = Color(0xFFA0A0A1);

  /// Background color for text form fields and input elements.
  /// RGB: #F3F3F3 (Very Light Grey)
  static const Color textFormBackground = Color(0xFFF3F3F3);

  /// Dark grey color (62 shade) for secondary UI elements and icons.
  /// RGB: #626262 (Dark Grey)
  static const Color grey62 = Color(0xFF626262);

  // ===========================================================================
  // Text Colors
  // ===========================================================================

  /// Primary text color for main body text and headlines.
  /// RGB: #000000 (Black)
  static const Color primaryText = Color(0xFF000000);

  /// Secondary text color for supporting text with lower visual hierarchy.
  /// RGB: #A8A8A9 (Medium Grey)
  static const Color secondaryText = Color(0xFFA8A8A9);

  /// Tertiary text color for disabled text or very subtle information.
  /// RGB: #C4C4C4 (Light Grey)
  static const Color tertiaryText = Color(0xFFC4C4C4);

  /// Dark grey text color (57 shade) for emphasis on secondary content.
  /// RGB: #575757 (Dark Grey)
  static const Color grey57 = Color(0xFF575757);
}
