/// File: injection_container.dart
/// Description: Service Locator for Dependency Injection.
///
/// This file provides centralized dependency injection configuration using
/// GetIt service locator pattern. It manages the instantiation and lifecycle
/// of all application dependencies including BLoCs, repositories, and services.
///
/// Benefits of this approach:
/// - Centralized dependency management in one location
/// - Easy to swap implementations for testing and development
/// - Reduces coupling between components
/// - Simplifies BLoC and service lifecycle management
library;

import 'package:stylish/core/constants/exports.dart';

/// Service Locator instance for dependency injection.
///
/// This global instance of GetIt provides access to all registered
/// dependencies throughout the application. It acts as a centralized
/// registry where factories and singletons can be registered and retrieved.
///
/// Usage example:
/// ```dart
/// // Register a factory
/// sl.registerFactory(() => MyBloc());
///
/// // Retrieve an instance
/// final cubit = sl<MyCubit>();
/// ```
final GetIt sl = GetIt.instance;

/// Initializes the dependency injection container by registering all
/// factories and singletons needed throughout the application.
///
/// This function is called during app initialization in main.dart to ensure
/// all dependencies are registered before the app runs. It registers:
/// - BLoCs and Cubits for state management
/// - Repositories for data access
/// - Services for business logic
/// - Use cases for specific operations
///
/// The registration order matters when dependencies have interdependencies.
/// Register lower-level services before higher-level ones that depend on them.
Future<void> init() async {
  // ===========================================================================
  // BLoCs and Cubits
  // ===========================================================================

  /// Register SplashCubit as a factory.
  /// Creates a new instance each time it's requested.
  sl
    ..registerFactory(SplashCubit.new)
    /// Register WelcomeCubit as a factory.
    /// Creates a new instance each time it's requested.
    ..registerFactory(WelcomeCubit.new);

  // ===========================================================================
  // Additional Services (Add here as needed)
  // ===========================================================================
  // Example: sl.registerSingleton<MyService>(MyService());
}
