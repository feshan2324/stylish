/// A utility class that defines all image asset paths used throughout the
///  Stylish application.
///
/// This class follows a singleton-like pattern with a private constructor to
/// prevent instantiation. All image paths are defined as static constants for
/// easy access and  consistency across the app.
///
/// Images are organized into logical categories:
/// - Icons for UI controls and authentication methods
/// - Illustrations for onboarding flows and branding elements
class AppImages {
  // Private constructor to prevent instantiation
  const AppImages._();

  // ===========================================================================
  // Icons
  // ===========================================================================

  /// User profile icon used in authentication and user-related screens.
  static const String user = 'assets/icons/User.svg';

  /// Apple logo icon used for Apple sign-in authentication method.
  static const String apple = 'assets/icons/apple.svg';

  /// Facebook logo icon used for Facebook sign-in authentication method.
  static const String facebook = 'assets/icons/facebook.svg';

  /// Google logo icon used for Google sign-in authentication method.
  static const String google = 'assets/icons/google.svg';

  /// Mail/envelope icon used for email input fields and email-related actions.
  static const String mail = 'assets/icons/Mail.svg';

  /// Password lock icon used for password input fields and security-related
  /// features.
  static const String password = 'assets/icons/password.svg';

  // ===========================================================================
  // Illustrations
  // ===========================================================================

  /// Main application logo used in splash screens and branding elements.
  static const String appLogo = 'assets/illustrations/app_logo.svg';

  /// First onboarding illustration displayed in the onboarding flow.
  static const String onboarding1 = 'assets/illustrations/onboarding_img_1.svg';

  /// Second onboarding illustration displayed in the onboarding flow.
  static const String onboarding2 = 'assets/illustrations/onboarding_img_2.svg';

  /// Third onboarding illustration displayed in the onboarding flow.
  static const String onboarding3 = 'assets/illustrations/onboarding_img_3.svg';
}
