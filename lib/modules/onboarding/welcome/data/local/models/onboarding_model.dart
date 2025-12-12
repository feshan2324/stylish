/// Data model representing a single onboarding/welcome screen page.
///
/// This model encapsulates all the content needed to display one page in the
/// onboarding flow, including:
/// - An illustration or image showing the feature
/// - A title summarizing the key benefit or feature
/// - A description providing additional details
///
/// Each onboarding page uses this model to maintain consistent structure and
/// ensure all required content is provided. The model is immutable to prevent
/// accidental modifications after creation.
///
/// Usage example:
/// ```dart
/// final page = OnboardModel(
///   image: AppImages.onboarding1,
///   title: 'Discover Fashion',
///   desc: 'Browse thousands of stylish products',
/// );
/// ```
///
/// See also:
/// - `WelcomeCubit` which manages a list of these models
/// - `WelcomePage` which displays the content from these models
class OnboardModel {
  /// Creates an onboarding page model.
  ///
  /// All parameters are required to ensure each onboarding page has complete
  /// content for display.
  ///
  /// Parameters:
  /// - [image]: Asset path to the illustration or image file
  /// - [title]: Primary heading text for the page
  /// - [desc]: Supporting description text providing more context
  OnboardModel({
    required this.image,
    required this.title,
    required this.desc,
  });

  /// Asset path to the illustration or image for this onboarding page.
  ///
  /// Typically an SVG file path from `AppImages` constants, displayed at the
  /// top of the page to visually represent the feature or benefit being
  /// highlighted.
  final String image;

  /// Primary title text for this onboarding page.
  ///
  /// A concise, attention-grabbing headline that summarizes the key feature
  /// or benefit. Displayed in a larger, prominent font style below the image.
  final String title;

  /// Description text providing additional details about the feature.
  ///
  /// Supporting text that elaborates on the title, typically 1-2 sentences
  /// explaining the benefit or how the feature works. Displayed in a smaller
  /// font below the title.
  final String desc;
}
