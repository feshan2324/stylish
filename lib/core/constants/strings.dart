/// A utility class that defines all hardcoded text strings used throughout
/// the Stylish application.
///
/// This class follows a singleton-like pattern with a private constructor to
/// prevent instantiation. All strings are defined as static constants for easy
/// access, consistency, and simplified localization across the app.
///
/// Strings are organized into logical categories:
/// - Application branding and naming
/// - Onboarding flow text and descriptions
/// - Authentication (login, sign up, password recovery)
/// - Social login provider names
/// - Form labels, placeholders, and agreements
///
/// Benefits of centralizing strings:
/// - Easy localization and translation management
/// - Prevents hardcoded strings scattered throughout codebase
/// - Ensures consistent terminology across the application
/// - Simplifies text updates and maintenance
class AppStrings {
  // Private constructor to prevent instantiation
  AppStrings._();

  // ===========================================================================
  // Application Branding
  // ===========================================================================

  /// The official name of the application displayed in splash screens,
  /// app headers, and branding elements.
  static const String appName = 'Stylish';

  // ===========================================================================
  // Onboarding Flow
  // ===========================================================================

  /// First onboarding screen title introducing product selection feature.
  static const String onboardingTitle1 = 'Choose Products';

  /// Second onboarding screen title introducing payment feature.
  static const String onboardingTitle2 = 'Make Payment';

  /// Third onboarding screen title introducing order fulfillment feature.
  static const String onboardingTitle3 = 'Get Your Order';

  /// Detailed description for the first onboarding screen explaining
  /// the product selection experience.
  static const String onboardingSubtitle1 =
      '''Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.''';

  /// Detailed description for the second onboarding screen explaining
  /// the payment process.
  static const String onboardingSubtitle2 =
      '''Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.''';

  /// Detailed description for the third onboarding screen explaining
  /// the order delivery process.
  static const String onboardingSubtitle3 =
      '''Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.''';

  /// Button label to skip the onboarding flow and proceed to main app.
  static const String skip = 'Skip';

  /// Button label to advance to the next onboarding screen.
  static const String next = 'Next';

  /// Button label to return to the previous onboarding screen.
  static const String prev = 'Prev';

  /// Button label to complete onboarding and start using the application.
  static const String getStarted = 'Get Started';

  // ===========================================================================
  // Login Screen
  // ===========================================================================

  /// Main greeting displayed on the login screen welcoming returning users.
  static const String welcomeBack = 'Welcome Back!';

  /// Input field label for username or email entry during login.
  static const String usernameOrEmail = 'Username or Email';

  /// Input field label for password entry during login.
  static const String password = 'Password';

  /// Primary button label to submit login credentials.
  static const String login = 'Login';

  /// Link text for users to access password recovery flow.
  static const String forgotPassword = 'Forgot Password?';

  /// Separator text between traditional login and social login options.
  static const String orContinueWith = '- OR Continue with -';

  /// Call-to-action text prompting users without an account to create one.
  static const String createAnAccountQuestion = 'Create An Account ';

  /// Button label to navigate to the sign-up screen.
  static const String signUp = 'Sign Up';

  // ===========================================================================
  // Social Authentication Providers
  // ===========================================================================

  /// Social login provider name for Google authentication.
  static const String google = 'Google';

  /// Social login provider name for Apple authentication.
  static const String apple = 'Apple';

  /// Social login provider name for Facebook authentication.
  static const String facebook = 'Facebook';

  // ===========================================================================
  // Sign Up Screen
  // ===========================================================================

  /// Main heading displayed on the account creation screen.
  static const String createAccount = 'Create an account';

  /// Input field label for confirming password during account creation.
  static const String confirmPassword = 'Confirm Password';

  /// First part of terms and conditions text displayed during registration.
  static const String registerAgreement1 = 'By clicking the';

  /// Second part of terms and conditions text displayed during registration.
  static const String registerAgreement2 =
      'button, you agree to the public offer';

  /// Button label to submit registration and create new account.
  static const String register = 'Register';

  /// Alternative button label for account creation.
  static const String createAccountButton = 'Create Account';

  /// Prompt text for existing users to navigate to login screen.
  static const String alreadyHaveAccount = 'I Already Have an Account ';

  /// Link text for users to proceed to the login screen.
  static const String loginNow = 'Login';

  // ===========================================================================
  // Password Recovery Flow
  // ===========================================================================

  /// Main heading displayed on the forgot password screen.
  static const String forgotPasswordTitle = 'Forgot password?';

  /// Placeholder text guiding users to enter their email address.
  static const String emailPlaceholder = 'Enter your email address';

  /// Informational note explaining the password recovery process and
  /// what users can expect after submission.
  static const String forgotPasswordNote =
      '* We will send you a message to set or reset your new password';

  /// Button label to submit the password recovery request.
  static const String submit = 'Submit';

  // ===========================================================================
  // Network / Connectivity Messages
  // ===========================================================================

  /// Message displayed when the device has no active internet connection.
  ///
  /// Use this to inform users that network-required features are unavailable
  /// and provide guidance to check their connection settings.
  static const String noInternetMsg =
      '''No internet connection. Please check your network settings and try again.''';

  /// Message displayed when the device's internet connection is restored.
  ///
  /// Use this to notify users that network features are available again and
  /// any pending background synchronization may resume.
  static const String restoredInternetMsg = 'Internet connection restored.';
}
