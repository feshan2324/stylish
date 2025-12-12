/// Welcome screen cubit managing onboarding pages and navigation.
///
/// This cubit handles the state and logic for the welcome/onboarding screen,
/// including:
/// - Managing the list of onboarding pages with content
/// - Tracking the current page index
/// - Handling page navigation (next, previous)
/// - Determining when to show skip/get started buttons
///
/// The cubit provides methods for page navigation and maintains state that
/// drives the UI's appearance and behavior throughout the onboarding flow.
///
/// Usage:
/// ```dart
/// final cubit = WelcomeCubit();
/// cubit.nextPage(); // Move to next page
/// cubit.previousPage(); // Move to previous page
/// ```
library;

import 'package:stylish/core/constants/exports.dart';

part 'welcome_state.dart';

/// Cubit for managing welcome screen state and page navigation.
///
/// Extends [Cubit] to provide state management for the onboarding/welcome
/// flow. Handles page transitions and provides data for rendering onboarding
/// content.
class WelcomeCubit extends Cubit<WelcomeState> {
  /// Creates a [WelcomeCubit] and initializes onboarding pages.
  ///
  /// Loads the onboarding data and emits [WelcomeLoaded] state with all
  /// pages ready for display.
  WelcomeCubit() : super(WelcomeInitial()) {
    _loadPages();
  }

  /// Loads the onboarding pages with content.
  ///
  /// Creates a list of onboarding pages with images, titles, and descriptions
  /// from app constants. Emits [WelcomeLoaded] state once pages are ready.
  void _loadPages() {
    final pages = [
      OnboardModel(
        image: AppImages.onboarding1,
        title: AppStrings.onboardingTitle1,
        desc: AppStrings.onboardingSubtitle1,
      ),
      OnboardModel(
        image: AppImages.onboarding2,
        title: AppStrings.onboardingTitle2,
        desc: AppStrings.onboardingSubtitle2,
      ),
      OnboardModel(
        image: AppImages.onboarding3,
        title: AppStrings.onboardingTitle3,
        desc: AppStrings.onboardingSubtitle3,
      ),
    ];

    emit(WelcomeLoaded(pages: pages, currentIndex: 0));
  }

  /// Navigates to the next onboarding page.
  ///
  /// Increments the current page index if not already at the last page.
  /// This method is called when the user taps the "Next" button.
  void nextPage() {
    if (state is WelcomeLoaded) {
      final currentState = state as WelcomeLoaded;
      if (currentState.currentIndex < currentState.pages.length - 1) {
        emit(
          currentState.copyWith(
            currentIndex: currentState.currentIndex + 1,
          ),
        );
      }
    }
  }

  /// Navigates to the previous onboarding page.
  ///
  /// Decrements the current page index if not already at the first page.
  /// This method is called when the user taps the "Prev" button.
  void previousPage() {
    if (state is WelcomeLoaded) {
      final currentState = state as WelcomeLoaded;
      if (currentState.currentIndex > 0) {
        emit(
          currentState.copyWith(
            currentIndex: currentState.currentIndex - 1,
          ),
        );
      }
    }
  }

  /// Updates the current page index.
  ///
  /// This method is called when the PageView changes pages via swipe gesture.
  /// It keeps the cubit state in sync with the PageView controller.
  ///
  /// Parameters:
  /// - [index]: The new page index to set.
  void updatePageIndex(int index) {
    if (state is WelcomeLoaded) {
      final currentState = state as WelcomeLoaded;
      emit(currentState.copyWith(currentIndex: index));
    }
  }
}
