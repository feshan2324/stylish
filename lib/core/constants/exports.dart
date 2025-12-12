/// A centralized barrel file that exports all commonly used packages and
/// core constants throughout the Stylish application.
///
/// This file serves as a single entry point for importing essential
/// dependencies, color constants, image assets, text strings, and theme
/// configurations. By using this barrel file, developers can import multiple
/// related items with a single import statement, reducing redundancy and
/// improving code maintainability.
///
/// Exported packages include:
/// - Flutter Material Design components and widgets
/// - SVG rendering support for scalable vector graphics
/// - Responsive UI design with Flutter ScreenUtil
/// - Google Fonts for typography customization
/// - Go Router for declarative routing and navigation
/// - Async and Future support for asynchronous programming
/// - BLoC and Flutter BLoC for state management
/// - Connectivity Plus for network status monitoring
/// - GetIt for dependency injection and service locator
/// - Flutter Localizations for internationalization support
/// - Core constants for colors, images, and strings
/// - Theme configurations and typography styles
/// - Splash screen for app initialization
///
/// Note: dart:ui is available directly where needed (e.g., in app_theme.dart
/// for PlatformDispatcher) to avoid naming conflicts with Flutter packages.
///
/// Usage example:
/// ```dart
/// import 'package:stylish/core/constants/exports.dart';
/// ```
library;

// ============================================================================
// Dart Core Libraries
// ============================================================================

/// Dart's async library providing support for asynchronous programming
/// including Futures, Streams, and async/await functionality for managing async operations.
export 'dart:async';

/// BLoC library providing the core foundation for the BLoC pattern including
/// Bloc, Cubit, and event handling for state management.
export 'package:bloc/bloc.dart';

/// Connectivity Plus package for detecting network connectivity status and
/// monitoring changes in device network connection state (WiFi, mobile, none).
export 'package:connectivity_plus/connectivity_plus.dart';

/// Equatable package for value-based equality comparison in Dart objects,
/// simplifying equality checks and reducing boilerplate code for state classes.
export 'package:equatable/equatable.dart';

/// Flutter's Material Design package providing core UI components, widgets,
/// and design system elements.
export 'package:flutter/material.dart';

/// Flutter BLoC package for state management and reactive programming.
export 'package:flutter_bloc/flutter_bloc.dart';

/// Flutter Localizations package providing localized strings and date/time
/// formatting for internationalization (i18n) support across different locales.
export 'package:flutter_localizations/flutter_localizations.dart';

/// Flutter ScreenUtil package for responsive UI design and adaptive layout
/// that scales widgets proportionally across different screen sizes and
/// orientations.
export 'package:flutter_screenutil/flutter_screenutil.dart';

/// Flutter SVG package for rendering and displaying scalable vector graphics
/// (SVG files) with support for animations and interactions.
export 'package:flutter_svg/svg.dart';

/// GetIt package providing a simple service locator for dependency injection
/// and IoC (Inversion of Control) container management.
export 'package:get_it/get_it.dart';

/// Go Router package providing declarative, type-safe routing and
/// navigation management for efficient handling of routes, deep linking, and
/// navigation state.
export 'package:go_router/go_router.dart';

/// Google Fonts package for accessing and applying Google's font library
/// to customize typography throughout the application.
export 'package:google_fonts/google_fonts.dart';

/// AppColors constant class containing all color definitions used in the
/// Stylish application including primary, secondary, text, and utility colors.
export 'package:stylish/core/constants/colors.dart';

/// AppImages constant class defining all image asset paths for icons,
/// illustrations, and branding elements.
export 'package:stylish/core/constants/image.dart';

/// AppStrings constant class with all hardcoded text strings used throughout
/// the application for easy localization and maintenance.
export 'package:stylish/core/constants/strings.dart';

/// Reusable custom widgets providing pre-built components for common UI
/// patterns throughout the application.
export 'package:stylish/core/constants/widgets.dart';

/// Connectivity status enum representing online/offline state used by
/// network-aware components and services.
export 'package:stylish/core/enums/connectivity_status.dart';

/// Pages enumeration defining all page/route names used for navigation
/// throughout the application with type-safe route management.
export 'package:stylish/core/enums/pages.dart';

/// BuildContext extension providing convenient getters for accessing theme,
/// navigation state, and other context-dependent utilities.
export 'package:stylish/core/extensions/context_extension.dart';

/// Application initializer that performs startup tasks (configuration,
/// logging, feature flags, etc.) before running the app.
export 'package:stylish/core/init/initializer.dart';

/// Injection container for dependency injection setup and service locator
/// configuration used throughout the application.
export 'package:stylish/core/services/injection_container.dart';

/// AppTheme configuration class providing unified theme settings including
/// light and dark theme definitions for consistent UI styling.
export 'package:stylish/core/theme/app_theme.dart';

/// Theme observer for monitoring system theme changes and updating app theme.
export 'package:stylish/core/theme/theme_observer.dart';

/// Typography class defining all text styles and font configurations used
/// across the application for consistent text hierarchy.
export 'package:stylish/core/theme/typography.dart';

/// Network cubit and utilities for monitoring connectivity state across
/// the app.
export 'package:stylish/core/utils/network/network_cubit.dart';

/// Splash Cubit for managing splash screen state.
export 'package:stylish/modules/onboarding/splash/presentation/cubit/splash_cubit.dart';

/// Splash screen page displayed during app initialization for branding and
/// loading state indication.
export 'package:stylish/modules/onboarding/splash/presentation/pages/splash.dart';

/// Onboarding model containing data for onboarding screen content and images.
export 'package:stylish/modules/onboarding/welcome/data/local/models/onboarding_model.dart';

/// Welcome Cubit for managing welcome screen state and navigation logic.
export 'package:stylish/modules/onboarding/welcome/presentation/cubit/welcome_cubit.dart';

/// Welcome screen page introducing app features and user journey to new users.
export 'package:stylish/modules/onboarding/welcome/presentation/pages/welcome.dart';

/// Root application widget used to bootstrap the Flutter app.
export 'package:stylish/my_app.dart';

/// Route observer for tracking and logging navigation events in the app.
export 'package:stylish/routes/route_observer.dart';

/// Application router providing the GoRouter configuration for the Stylish app.
export 'package:stylish/routes/router.dart';

/// Routes configuration with extension methods for type-safe navigation.
export 'package:stylish/routes/routes.dart';
