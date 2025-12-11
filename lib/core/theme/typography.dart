import 'package:stylish/core/constants/exports.dart';

/// A utility class that defines centralized typography configurations for the
/// Stylish application.
///
/// This class provides a comprehensive text theme using the Montserrat font
/// family from Google Fonts. It follows Material Design 3 specifications for
/// text hierarchy and includes precise font sizing, weight, and line height
/// configurations.
///
/// The typography is organized into logical categories:
/// - Display styles: Large, prominent text for major headlines
/// - Headline styles: Secondary headlines with varying sizes
/// - Title styles: Subheadings and section titles
/// - Body styles: Main content text at different sizes
/// - Label styles: Button labels and captions
///
/// All text styles use Montserrat font with carefully calculated line heights
/// for optimal readability and visual hierarchy. Font sizes range from 11px
/// (small labels) to 57px (large displays).
///
/// Usage example:
/// ```dart
/// Text(
///   'Welcome',
///   style: AppTypography.textTheme.displayLarge,
/// );
/// ```
class AppTypography {
  // Private constructor to prevent instantiation
  const AppTypography._();

  /// Complete text theme for the Stylish application.
  ///
  /// This TextTheme provides all Material Design text styles using the
  /// Montserrat font family. Each style includes:
  /// - Font size optimized for its intended use
  /// - Font weight (regular, medium, semi-bold) for visual hierarchy
  /// - Line height calculated as a ratio for consistent spacing
  /// - Letter spacing where appropriate for specific styles
  ///
  /// The theme is automatically applied to all text widgets through
  /// ThemeData.textTheme and can be accessed via Theme.of(context).textTheme
  static final TextTheme textTheme = TextTheme(
    // ───────── Display Styles ─────────
    /// Large display text (57px) for prominent headlines.
    /// Regular weight, used for maximum visual impact on splash screens
    /// and major section headers.
    displayLarge: GoogleFonts.montserrat(
      fontSize: 57,
      height: 64 / 57,
      fontWeight: FontWeight.w400,
    ),

    /// Medium display text (45px) for secondary display purposes.
    /// Regular weight, used for large section headlines and prominent
    /// announcements.
    displayMedium: GoogleFonts.montserrat(
      fontSize: 45,
      height: 52 / 45,
      fontWeight: FontWeight.w400,
    ),

    /// Small display text (36px) for tertiary display purposes.
    /// Regular weight, used for major content section headers.
    displaySmall: GoogleFonts.montserrat(
      fontSize: 36,
      height: 44 / 36,
      fontWeight: FontWeight.w400,
    ),

    // ───────── Headline Styles ─────────
    /// Large headline text (32px) for main section headers.
    /// Semi-bold weight for visual emphasis without being too heavy.
    /// Used for primary content section titles.
    headlineLarge: GoogleFonts.montserrat(
      fontSize: 32,
      height: 40 / 32,
      fontWeight: FontWeight.w600,
    ),

    /// Medium headline text (28px) for secondary section headers.
    /// Semi-bold weight for visual hierarchy within content sections.
    /// Used for subsection titles and card headers.
    headlineMedium: GoogleFonts.montserrat(
      fontSize: 28,
      height: 36 / 28,
      fontWeight: FontWeight.w600,
    ),

    /// Small headline text (24px) for tertiary section headers.
    /// Semi-bold weight for subtle section differentiation.
    /// Used for content subheader and dialog titles.
    headlineSmall: GoogleFonts.montserrat(
      fontSize: 24,
      height: 32 / 24,
      fontWeight: FontWeight.w600,
    ),

    // ───────── Title Styles ─────────
    /// Large title text (22px) for card titles and list item headers.
    /// Semi-bold weight with increased line height for clear hierarchy.
    /// Primary use case: card titles and major list item headers.
    titleLarge: GoogleFonts.montserrat(
      fontSize: 22,
      height: 28 / 22,
      fontWeight: FontWeight.w600,
    ),

    /// Medium title text (16px) with letter spacing for app bar titles.
    /// Semi-bold weight with subtle letter spacing for visual clarity.
    /// Primary use case: app bar titles, tab labels, and widget headers.
    titleMedium: GoogleFonts.montserrat(
      fontSize: 16,
      height: 24 / 16,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
    ),

    /// Small title text (14px) for form labels and small section headers.
    /// Medium weight with letter spacing for form field consistency.
    /// Primary use case: form labels, small headers, and captions.
    titleSmall: GoogleFonts.montserrat(
      fontSize: 14,
      height: 20 / 14,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
    ),

    // ───────── Body Styles ─────────
    /// Large body text (16px) for main content paragraphs.
    /// Regular weight, commonly used font size for primary body text
    /// providing optimal readability for extended reading.
    bodyLarge: GoogleFonts.montserrat(
      fontSize: 16,
      height: 24 / 16,
      fontWeight: FontWeight.w400,
    ),

    /// Medium body text (14px) for secondary content and descriptions.
    /// Regular weight, used for supporting text, descriptions, and
    /// secondary content that accompanies bodyLarge.
    bodyMedium: GoogleFonts.montserrat(
      fontSize: 14,
      height: 20 / 14,
      fontWeight: FontWeight.w400,
    ),

    /// Small body text (12px) for tertiary content and fine print.
    /// Regular weight, used for helper text, footnotes, and subtle
    /// information that is secondary to main content.
    bodySmall: GoogleFonts.montserrat(
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w400,
    ),

    // ───────── Label / Button Styles ─────────
    /// Large button label text (14px) for primary action buttons.
    /// Semi-bold weight with 2% letter spacing (0.28px) for emphasis.
    /// Used for button text, call-to-action labels, and important actions.
    labelLarge: GoogleFonts.montserrat(
      fontSize: 14,
      height: 24 / 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.28,
    ),

    /// Medium button label text (12px) for secondary actions and badges.
    /// Medium weight with consistent line height for compact sizing.
    /// Used for secondary buttons, badges, and smaller action elements.
    labelMedium: GoogleFonts.montserrat(
      fontSize: 12,
      height: 16 / 12,
      fontWeight: FontWeight.w500,
    ),

    /// Small button label text (11px) for tertiary actions and tags.
    /// Medium weight for subtle but distinct labeling.
    /// Used for small tags, minor actions, and compact labels.
    labelSmall: GoogleFonts.montserrat(
      fontSize: 11,
      height: 16 / 11,
      fontWeight: FontWeight.w500,
    ),
  );
}
