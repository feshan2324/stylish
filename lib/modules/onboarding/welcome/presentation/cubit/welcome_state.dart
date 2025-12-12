/// States for the welcome/onboarding screen presentation logic.
///
/// This file defines all possible states during the welcome screen lifecycle:
/// - [WelcomeInitial] - Initial state before pages are loaded
/// - [WelcomeLoaded] - Pages loaded and ready to display with current index
///
/// The sealed class pattern ensures exhaustive state handling.
part of 'welcome_cubit.dart';

/// Base sealed class for all welcome screen states.
///
/// Extends [Equatable] for value-based state comparisons.
sealed class WelcomeState extends Equatable {
  /// Creates a [WelcomeState].
  const WelcomeState();
}

/// Initial state before onboarding pages are loaded.
///
/// This state exists briefly during cubit initialization before
/// transitioning to [WelcomeLoaded].
final class WelcomeInitial extends WelcomeState {
  @override
  List<Object> get props => [];
}

/// State containing loaded onboarding pages and current page index.
///
/// This state provides all data needed to render the onboarding flow:
/// - List of onboarding pages with content
/// - Current page index for tracking user position
/// - Helper getters for UI logic (first page, last page, etc.)
final class WelcomeLoaded extends WelcomeState {
  /// Creates a [WelcomeLoaded] state.
  const WelcomeLoaded({
    required this.pages,
    required this.currentIndex,
  });

  /// List of onboarding pages with images, titles, and descriptions.
  final List<OnboardModel> pages;

  /// Current page index (0-based).
  final int currentIndex;

  /// Whether the user is on the first page.
  bool get isFirstPage => currentIndex == 0;

  /// Whether the user is on the last page.
  bool get isLastPage => currentIndex == pages.length - 1;

  /// Creates a copy of this state with updated values.
  WelcomeLoaded copyWith({
    List<OnboardModel>? pages,
    int? currentIndex,
  }) {
    return WelcomeLoaded(
      pages: pages ?? this.pages,
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }

  @override
  List<Object> get props => [pages, currentIndex];
}
