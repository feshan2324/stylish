/// Splash screen page displaying the app logo and name with animations.
///
/// This page serves as the initial loading screen shown when the app launches.
/// It displays the Stylish brand logo and app name with coordinated slide and
/// fade animations. The page uses [SplashCubit] to manage animation lifecycle
/// and provides the [TickerProvider] needed for animation controllers.
///
/// The splash screen features:
/// - Logo sliding in from the left
/// - App name sliding in from the right
/// - Fade-in effect for both elements
/// - Automatic navigation to the next screen after animation completes
///
/// The widget waits for [SplashAnimationReady] state before rendering
/// animations to ensure all animation controllers are properly initialized.
///
/// See also:
/// - [SplashCubit] for animation management and state control
/// - [SplashState] for available states during splash lifecycle
library;

import 'package:stylish/core/constants/exports.dart';

/// A stateful widget that displays the animated splash screen.
///
/// This widget provides the [TickerProvider] mixin required for animation
/// controllers managed by [SplashCubit]. It initializes animations on mount
/// and ensures proper cleanup on disposal.
class SplashPage extends StatefulWidget {
  /// Creates a splash page.
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

/// Private state class for [SplashPage] that provides ticker for animations.
///
/// This state class uses [SingleTickerProviderStateMixin] to provide the vsync
/// ticker needed by [SplashCubit]'s animation controller. It handles the
/// lifecycle of animation initialization and cleanup.
class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  /// Reference to the SplashCubit stored during initialization.
  ///
  /// This reference is saved early to avoid accessing the widget tree during
  /// disposal, which would cause errors when the widget is being unmounted.
  late final SplashCubit _cubit;

  @override
  void initState() {
    super.initState();
    // Store cubit reference for safe access during disposal
    _cubit = context.read<SplashCubit>();
    // Initialize animations with this widget as the TickerProvider
    // Using unawaited as initState cannot be async but we want animations
    // to start immediately without blocking widget initialization
    unawaited(_cubit.initAnimations(this));
  }

  @override
  void dispose() {
    // Clean up animation resources using stored cubit reference
    _cubit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        // Navigate to welcome screen when navigation state is emitted
        if (state is SplashNavigateToWelcome) {
          context.pushReplacementNamed(Pages.welcome.screenName);
        }
      },
      child: Scaffold(
        body: Center(
          child: BlocBuilder<SplashCubit, SplashState>(
            builder: (context, state) {
              // Wait for animations to be ready before rendering
              if (state is! SplashAnimationReady) {
                return const SizedBox.shrink();
              }

              return _AnimatedSplashContent(state: state);
            },
          ),
        ),
      ),
    );
  }
}

/// Private widget that renders the animated splash screen content.
///
/// Displays the app logo and name with coordinated fade and slide animations.
/// This widget is extracted for better separation of concerns and testability.
class _AnimatedSplashContent extends StatelessWidget {
  /// Creates animated splash content with the given animation state.
  const _AnimatedSplashContent({
    required this.state,
  });

  /// The animation ready state containing all animation controllers.
  final SplashAnimationReady state;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: state.fade,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 9,
        children: [
          _SplashLogo(animation: state.logoOffset),
          _SplashAppName(animation: state.textOffset),
        ],
      ),
    );
  }
}

/// Private widget that renders the animated app logo.
///
/// The logo slides in from the left side with the provided offset animation.
class _SplashLogo extends StatelessWidget {
  /// Creates a splash logo with slide animation.
  const _SplashLogo({
    required this.animation,
  });

  /// The offset animation for sliding the logo into view.
  final Animation<Offset> animation;

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: animation,
      child: SvgPicture.asset(AppImages.appLogo),
    );
  }
}

/// Private widget that renders the animated app name text.
///
/// The app name slides in from the right side with the provided offset
/// animation. Uses Libre Caslon Text font family for elegant typography.
class _SplashAppName extends StatelessWidget {
  /// Creates a splash app name with slide animation.
  const _SplashAppName({
    required this.animation,
  });

  /// The offset animation for sliding the text into view.
  final Animation<Offset> animation;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.theme.colorScheme;
    return SlideTransition(
      position: animation,
      child: Text(
        AppStrings.appName,
        style: context.theme.textTheme.headlineLarge?.copyWith(
          fontFamily: GoogleFonts.libreCaslonText().fontFamily,
          fontSize: 40,
          height: 22 / 40,
          color: colorScheme.primary,
        ),
      ),
    );
  }
}
