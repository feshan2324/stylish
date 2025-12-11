/// An enumeration defining all page/route names used for navigation throughout
/// the Stylish application.
///
/// This enum serves as a centralized source of truth for all available routes,
/// ensuring type-safe navigation and preventing hardcoded route strings
/// scattered throughout the codebase. Each enum value represents a distinct
/// screen or page in the application's navigation hierarchy.
///
/// Pages are organized logically by user flow:
/// - Initialization: Splash screen for app startup
/// - Authentication: Onboarding, sign in, sign up, and password recovery flows
/// - Shopping: Home, products, trending items, shop, and checkout
/// - User Management: Profile and order tracking
/// - Checkout: Shipping, order placement, and confirmation
///
/// Usage example:
/// ```dart
/// context.push(Pages.homePage.name);
/// GoRouter.of(context).pushNamed(Pages.signIn.name);
/// ```
enum Pages {
  /// Splash screen displayed during app initialization.
  /// Shows the app logo and loading state while preparing the app.
  splash,

  /// Welcome screen introducing the app features and user journey.
  /// Guides new users through product selection, payment, and order fulfillment
  /// features. Can display multiple screens within this single welcome page.
  welcome,
  //
  // /// Sign-in/login page for existing users.
  // /// Allows users to authenticate with email/username and password.
  // signIn,
  //
  // /// Sign-up/registration page for new users.
  // /// Allows users to create a new account with email and password.
  // signUp,
  //
  // /// Forgot password recovery page.
  // /// Enables users to reset their password via email verification.
  // forgotPassword,
  //
  // /// Get started page presented after onboarding completion.
  // /// Transition screen that leads to the main application.
  // getStarted,
  //
  // /// Home page displaying main shopping interface.
  // /// Shows featured products, categories, and promotional content.
  // homePage,
  //
  // /// Trending products page showcasing popular items.
  // /// Displays best-selling and trending products with filters.
  // trendingProducts,
  //
  // /// Shop/catalog page for browsing all products.
  // /// Provides comprehensive product listing with search and filter
  // /// capabilities.
  // shopPage,
  //
  // /// User profile page for account management.
  // /// Displays user information, order history, and account settings.
  // profile,
  //
  // /// Shopping cart and checkout page.
  // /// Allows users to review selected items and proceed to payment.
  // checkout,
  //
  // /// Order placement confirmation page.
  // /// Displays order summary and confirmation after purchase.
  // placeOrder,
  //
  // /// Shipping/delivery information page.
  // /// Shows shipping options, address selection, and delivery tracking.
  // shipping,
}
