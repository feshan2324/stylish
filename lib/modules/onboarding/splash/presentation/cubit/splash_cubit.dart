/// Splash screen cubit managing animations and navigation timing.
///
/// This cubit handles the lifecycle of the splash screen, including:
/// - Initialization and coordination of multiple animations
/// - Timing control for automatic navigation to the welcome screen
/// - Resource cleanup for animation controllers
///
/// The splash screen features coordinated animations:
/// - Logo slides in from the left with easeOut curve
/// - App name text slides in from the right with easeOut curve
/// - Both elements fade in with easeIn curve
/// - All animations run simultaneously for 900 milliseconds
/// - After 4 seconds total, navigation to welcome screen is triggered
///
/// State transitions:
/// 1. [SplashInitial] - Initial state before animations setup
/// 2. [SplashAnimationReady] - Animations initialized and running
/// 3. [SplashNavigateToWelcome] - Ready to navigate to welcome screen
///
/// Usage:
/// ```dart
/// final cubit = SplashCubit();
/// cubit.initAnimations(vsync);
/// // Animations start and navigation occurs after 4 seconds
/// cubit.dispose(); // Clean up when done
/// ```
library;

import 'package:stylish/core/constants/exports.dart';

part 'splash_state.dart';

/// Cubit for managing splash screen animations and navigation logic.
///
/// Extends [Cubit] to provide state management for the splash screen
/// presentation layer. Handles animation controller lifecycle and timing
/// for automatic navigation to the next screen in the onboarding flow.
class SplashCubit extends Cubit<SplashState> {
  /// Creates a [SplashCubit] with initial state.
  ///
  /// Initializes the cubit in [SplashInitial] state, ready to set up
  /// animations when [initAnimations] is called.
  SplashCubit() : super(SplashInitial());

  /// Initializes and starts all splash screen animations.
  ///
  /// This method creates and configures multiple coordinated animations:
  /// - Animation controller with 900ms duration
  /// - Logo slide animation from left (-0.3x offset) to center
  /// - Text slide animation from right (0.3x offset) to center
  /// - Fade-in animation for both elements
  ///
  /// All animations are started immediately via `controller.forward()` and
  /// the navigation timer begins once animations are ready.
  ///
  /// The [vsync] parameter is required for the animation controller to
  /// synchronize with the display refresh rate, preventing off-screen
  /// animations and improving performance.
  ///
  /// After setup, emits [SplashAnimationReady] state containing all
  /// animation objects needed by the UI layer.
  ///
  /// Parameters:
  /// - [vsync]: The [TickerProvider] for synchronizing animations with
  ///   screen refresh, typically provided by a [State] with
  ///   [SingleTickerProviderStateMixin].
  Future<void> initAnimations(TickerProvider vsync) async {
    // Create animation controller with 900ms duration
    final controller = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 900),
    );

    // Logo slides in from left with easeOut curve for smooth deceleration
    final logoOffset =
        Tween<Offset>(
          begin: const Offset(-0.3, 0),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(parent: controller, curve: Curves.easeOut),
        );

    // Text slides in from right with easeOut curve for smooth deceleration
    final textOffset =
        Tween<Offset>(
          begin: const Offset(0.3, 0),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(parent: controller, curve: Curves.easeOut),
        );

    // Fade animation with easeIn curve for gradual appearance
    final fade = CurvedAnimation(
      parent: controller,
      curve: Curves.easeIn,
    );

    // Emit state with all animations ready for UI consumption
    // This must happen BEFORE starting animations so UI can observe them
    emit(
      SplashAnimationReady(
        controller: controller,
        logoOffset: logoOffset,
        textOffset: textOffset,
        fade: fade,
      ),
    );

    // Start all animations simultaneously after state is emitted
    unawaited(controller.forward());

    // Start navigation timer after animations are ready
    startNavigation();
  }

  /// Starts a timer to navigate to the welcome screen after 4 seconds.
  ///
  /// This method creates a delayed execution that waits 4 seconds before
  /// emitting [SplashNavigateToWelcome] state. The delay allows users to
  /// view the splash screen animations and branding before proceeding to
  /// the welcome screen.
  ///
  /// The navigation state is only emitted if the cubit hasn't been closed,
  /// preventing navigation attempts after the widget is disposed. This
  /// check is crucial for avoiding state emissions after disposal errors.
  ///
  /// The 4-second duration includes:
  /// - 900ms for animations to complete
  /// - ~3.1s for users to view the final splash screen state
  void startNavigation() {
    Future.delayed(const Duration(seconds: 4), () {
      if (!isClosed) {
        emit(SplashNavigateToWelcome());
      }
    });
  }

  /// Disposes animation controller resources when splash screen is done.
  ///
  /// This method safely cleans up the animation controller to prevent memory
  /// leaks. It checks if the current state contains an animation controller
  /// before attempting disposal, ensuring safe cleanup regardless of state.
  ///
  /// Should be called from the widget's dispose method before the cubit
  /// itself is disposed. This ensures proper resource cleanup order:
  /// 1. Dispose animation controller (this method)
  /// 2. Dispose cubit (handled by BLoC framework)
  ///
  /// Important: This is separate from the cubit's [close] method because
  /// animation controllers need to be disposed before the state object
  /// becomes inaccessible.
  void dispose() {
    if (state is SplashAnimationReady) {
      (state as SplashAnimationReady).controller.dispose();
    }
  }
}
