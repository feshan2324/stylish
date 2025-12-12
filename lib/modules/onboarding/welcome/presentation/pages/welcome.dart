/// Welcome/Onboarding screen displaying app features and benefits.
///
/// This screen guides new users through the app's key features with:
/// - Multiple pages showing different features
/// - Swipeable page view with smooth transitions
/// - Page indicators showing progress
/// - Navigation buttons (Skip, Prev, Next, Get Started)
/// - Responsive design adapting to different screen sizes
///
/// The screen uses [WelcomeCubit] for state management and page navigation.
/// Users can swipe between pages or use navigation buttons to proceed through
/// the onboarding flow.
///
/// See also:
/// - [WelcomeCubit] for state management and navigation logic
/// - [OnboardModel] for onboarding page data structure
library;

import 'package:stylish/core/constants/exports.dart';

/// A stateful widget displaying the welcome/onboarding flow.
///
/// Provides page view functionality and navigation controls for guiding
/// users through onboarding content.
class WelcomePage extends StatefulWidget {
  /// Creates a welcome page.
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

/// Private state class for [WelcomePage].
///
/// Manages the PageView controller and coordinates with [WelcomeCubit]
/// for state management and navigation logic.
class _WelcomePageState extends State<WelcomePage> {
  /// Page controller for managing PageView scrolling and animation.
  final PageController _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<WelcomeCubit, WelcomeState>(
          builder: (context, state) {
            final cubit = context.welcomeCubit;
            if (state is! WelcomeLoaded) {
              return const Center(child: CircularProgressIndicator());
            }

            return Column(
              children: [
                _TopBar(
                  currentIndex: state.currentIndex,
                  totalPages: state.pages.length,
                  onSkip: () {
                    // TODO: Navigate to home/login
                  },
                ),
                Expanded(
                  child: _OnboardingPageView(
                    controller: _controller,
                    pages: state.pages,
                    onPageChanged: cubit.updatePageIndex,
                  ),
                ),
                _BottomNavigation(
                  controller: _controller,
                  state: state,
                  onPrevious: () async {
                    cubit.previousPage();
                    await _controller.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                    );
                  },
                  onNext: () async {
                    if (state.isLastPage) {
                      // TODO: Navigate to home/login
                    } else {
                      cubit.nextPage();
                      await _controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                      );
                    }
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Private widget for the top bar with page counter and skip button.
class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.currentIndex,
    required this.totalPages,
    required this.onSkip,
  });

  final int currentIndex;
  final int totalPages;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 17,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _PageCounter(currentIndex: currentIndex, totalPages: totalPages),
          _SkipButton(onSkip: onSkip, isFirstPage: currentIndex == 0),
        ],
      ),
    );
  }
}

/// Private widget displaying current page number.
class _PageCounter extends StatelessWidget {
  const _PageCounter({
    required this.currentIndex,
    required this.totalPages,
  });

  final int currentIndex;
  final int totalPages;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: context.theme.textTheme.headlineMedium?.copyWith(
          color: context.theme.colorScheme.onPrimary,
        ),
        children: [
          TextSpan(
            text: '${currentIndex + 1}',
            style: context.theme.textTheme.headlineMedium?.copyWith(
              color: context.theme.colorScheme.secondary,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(text: '/$totalPages'),
        ],
      ),
    );
  }
}

/// Private widget for skip button.
class _SkipButton extends StatelessWidget {
  const _SkipButton({
    required this.onSkip,
    required this.isFirstPage,
  });

  final VoidCallback onSkip;
  final bool isFirstPage;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onSkip,
      child: Text(
        AppStrings.skip,
        style: context.theme.textTheme.headlineMedium?.copyWith(
          color: isFirstPage
              ? context.theme.colorScheme.onPrimary
              : context.theme.colorScheme.secondary,
        ),
      ),
    );
  }
}

/// Private widget for the onboarding PageView.
class _OnboardingPageView extends StatelessWidget {
  const _OnboardingPageView({
    required this.controller,
    required this.pages,
    required this.onPageChanged,
  });

  final PageController controller;
  final List<OnboardModel> pages;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller,
      itemCount: pages.length,
      onPageChanged: onPageChanged,
      itemBuilder: (context, index) {
        return _OnboardingPageContent(page: pages[index]);
      },
    );
  }
}

/// Private widget for individual onboarding page content.
class _OnboardingPageContent extends StatelessWidget {
  const _OnboardingPageContent({required this.page});

  final OnboardModel page;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(page.image),
          const SizedBox(height: 15),
          Column(
            spacing: 10,
            children: [
              Text(
                page.title,
                textAlign: TextAlign.center,
                style: context.theme.textTheme.bodyLarge?.copyWith(
                  color: context.theme.colorScheme.secondary,
                ),
              ),
              Text(
                page.desc,
                textAlign: TextAlign.center,
                style: context.theme.textTheme.labelLarge?.copyWith(
                  color: context.theme.colorScheme.onPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Private widget for bottom navigation with indicators and buttons.
class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation({
    required this.controller,
    required this.state,
    required this.onPrevious,
    required this.onNext,
  });

  final PageController controller;
  final WelcomeLoaded state;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _PreviousButton(
          visible: !state.isFirstPage,
          onPressed: onPrevious,
        ),
        _PageIndicators(
          controller: controller,
          pageCount: state.pages.length,
          currentIndex: state.currentIndex,
        ),
        _NextButton(
          isLastPage: state.isLastPage,
          onPressed: onNext,
        ),
      ],
    );
  }
}

/// Private widget for previous button.
class _PreviousButton extends StatelessWidget {
  const _PreviousButton({
    required this.visible,
    required this.onPressed,
  });

  final bool visible;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Align(
        alignment: Alignment.centerLeft,
        child: Visibility(
          visible: visible,
          child: TextButton(
            onPressed: onPressed,
            child: Text(
              AppStrings.prev,
              style: context.theme.textTheme.headlineMedium?.copyWith(
                color: context.theme.colorScheme.onPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Private widget for page indicators.
class _PageIndicators extends StatelessWidget {
  const _PageIndicators({
    required this.controller,
    required this.pageCount,
    required this.currentIndex,
  });

  final PageController controller;
  final int pageCount;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          pageCount,
          (index) => AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 10,
            width: currentIndex == index ? 40 : 10,
            decoration: BoxDecoration(
              color: currentIndex == index
                  ? context.theme.colorScheme.secondary
                  : context.theme.colorScheme.onPrimary,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
      ),
    );
  }
}

/// Private widget for next/get started button.
class _NextButton extends StatelessWidget {
  const _NextButton({
    required this.isLastPage,
    required this.onPressed,
  });

  final bool isLastPage;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Align(
        alignment: Alignment.centerRight,
        child: TextButton(
          onPressed: onPressed,
          child: Text(
            isLastPage ? AppStrings.getStarted : AppStrings.next,
            style: context.theme.textTheme.headlineMedium?.copyWith(
              color: context.theme.colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
