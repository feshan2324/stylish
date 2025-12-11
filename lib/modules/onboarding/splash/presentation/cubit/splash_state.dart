/// States for the splash screen presentation logic.
///
/// This file defines all possible states during the splash screen lifecycle,
/// from initial load through animation setup to navigation trigger.
///
/// State hierarchy:
/// - [SplashState] - Sealed base class for type-safe state handling
///   - [SplashInitial] - Initial state before animations are set up
///   - [SplashAnimationReady] - Animations initialized and running
///   - [SplashNavigateToWelcome] - Ready to navigate to welcome screen
///
/// The sealed class pattern ensures exhaustive state handling in when
/// expressions and switch statements, improving type safety and preventing
/// unhandled state scenarios.
part of 'splash_cubit.dart';

/// Base sealed class for all splash screen states.
///
/// This sealed class enforces exhaustive handling of all possible splash
/// states at compile time. By being sealed, it restricts subclassing to
/// this file only, ensuring all state variants are known and handled.
///
/// Extends [Equatable] to enable value-based state comparisons in BLoC,
/// preventing unnecessary widget rebuilds when state content is unchanged.
sealed class SplashState extends Equatable {
  /// Creates a [SplashState].
  const SplashState();

  @override
  List<Object?> get props => [];
}

/// Initial state of the splash screen before animations are initialized.
///
/// This state represents the splash screen in its initial, uninitialized
/// state. It's emitted immediately when [SplashCubit] is created and
/// persists until [SplashCubit.initAnimations] is called.
///
/// During this state, the UI typically shows nothing or a loading indicator
/// until animations are ready to be displayed.
final class SplashInitial extends SplashState {}

/// State containing initialized and running splash screen animations.
///
/// This state is emitted once all animations have been created and started.
/// It provides the UI layer with all necessary animation objects to render
/// the animated splash screen with coordinated logo, text, and fade effects.
///
/// The state includes:
/// - [controller]: The main animation controller driving all animations
/// - [logoOffset]: Slide animation for the logo (left to center)
/// - [textOffset]: Slide animation for the text (right to center)
/// - [fade]: Fade-in animation for overall opacity
///
/// All animations run simultaneously with a 900ms duration and use
/// coordinated curves (easeOut for slides, easeIn for fade) to create
/// a polished entrance effect.
final class SplashAnimationReady extends SplashState {
  /// Creates a [SplashAnimationReady] state with animation objects.
  const SplashAnimationReady({
    required this.controller,
    required this.logoOffset,
    required this.textOffset,
    required this.fade,
  });

  /// The animation controller managing the lifecycle of all animations.
  ///
  /// This controller coordinates the timing and playback of all splash
  /// animations. It has a 900ms duration and is automatically started
  /// when this state is emitted.
  ///
  /// The controller must be disposed when no longer needed to prevent
  /// memory leaks, which is handled by [SplashCubit.dispose].
  final AnimationController controller;

  /// Slide animation for the app logo moving from left to center.
  ///
  /// This animation slides the logo from an offset of -0.3 (30% screen
  /// width to the left) to the center (0,0 offset). It uses an easeOut
  /// curve for smooth deceleration as the logo reaches its final position.
  final Animation<Offset> logoOffset;

  /// Slide animation for the app name text moving from right to center.
  ///
  /// This animation slides the text from an offset of 0.3 (30% screen
  /// width to the right) to the center (0,0 offset). It uses an easeOut
  /// curve to create a mirrored effect with the logo animation.
  final Animation<Offset> textOffset;

  /// Fade-in animation controlling overall opacity of splash elements.
  ///
  /// This animation fades both the logo and text from transparent to
  /// fully opaque. It uses an easeIn curve to gradually increase
  /// visibility, coordinating with the slide animations for a cohesive
  /// entrance effect.
  final Animation<double> fade;

  @override
  List<Object?> get props => [controller, logoOffset, textOffset, fade];
}

/// State emitted when it's time to navigate to the welcome screen.
///
/// This state is emitted after the splash animations complete and the
/// designated 4-second delay period has elapsed. It signals the UI layer
/// to perform navigation to the welcome screen using route replacement
/// via GoRouter.
///
/// When the UI receives this state, it should:
/// 1. Use `context.go(Pages.welcome.screenPath)` for navigation
/// 2. This replaces the splash route, preventing back navigation
/// 3. Ensure proper resource cleanup has occurred before navigation
///
/// The navigation is automatic and requires no user interaction, providing
/// a seamless transition from splash to the main onboarding flow.
final class SplashNavigateToWelcome extends SplashState {}
