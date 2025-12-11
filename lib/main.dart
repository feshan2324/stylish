import 'package:stylish/core/constants/exports.dart';

/// Entry point for the Stylish application.
///
/// This file performs the minimal but critical startup sequence before the
/// Flutter widget tree is created:
/// 1. Runs app-level initialization (`AppInitializer.initialize`) for
///    configuration, logging, feature flags, and any synchronous startup
///    work.
/// 2. Initializes the dependency injection/service locator (`init()`), which
///    registers BLoCs, services, repositories and other dependencies used
///    across the app via GetIt.
/// 3. Bootstraps the Flutter application by providing the global
///    `NetworkCubit` and running the root `MyApp` widget.
///
/// Notes:
/// - The `NetworkCubit` is provided at the top of the widget tree so that
///   connectivity state is available throughout the app.
/// - `AppInitializer.initialize()` and `init()` should complete before the
///   app UI is built to avoid race conditions when resolving dependencies.
///
/// Example:
/// ```dart
/// import 'package:stylish/core/constants/exports.dart';
///
/// Future<void> main() async {
///   await AppInitializer.initialize();
///   await init();
///   runApp(BlocProvider(create: (_) => NetworkCubit(), child: const MyApp()));
/// }
/// ```
Future<void> main() async {
  // Perform app initialization, including configuration setup
  await AppInitializer.initialize();

  // Initialize dependency injection
  await init();

  // Run the app by creating and running the root widget (MyApp).
  // Provide top-level Cubits/Blocs (NetworkCubit) so they are accessible
  // from anywhere in the widget tree.
  runApp(
    BlocProvider(
      create: (_) => NetworkCubit(),
      child: const MyApp(),
    ),
  );
}
