import 'package:stylish/core/constants/exports.dart';

/// The root application widget of the Stylish application.
///
/// [MyApp] is a stateful widget that bootstraps the entire Flutter application
/// It serves as the foundation for all routing, theming, localization, and
/// network connectivity management throughout the app.
///
/// **Architecture & Key Components:**
///
/// 1. **Theme Observation ([ThemeObserver] with [WidgetsBindingObserver])**
///    - Monitors system theme changes in real-time using platform brightness
///      detection.
///    - Automatically updates app theme when user changes system dark/light
///      mode settings.
///    - Provides detailed logging of theme transitions for debugging.
///    - Streams theme changes throughout the app for reactive UI updates.
///
/// 2. **Responsive Design Layer ([ScreenUtilInit])**
///    - Wraps the app to enable responsive UI scaling across different screen
///      sizes and orientations using the `flutter_screenutil` package.
///    - Ensures widgets scale proportionally based on device dimensions.
///
/// 3. **Dynamic Theme Layer ([ValueListenableBuilder])**
///    - Listens to [AppTheme.isDarkMode] ValueNotifier for real-time theme
///      switching between light and dark modes.
///    - Rebuilds the MaterialApp whenever the theme preference changes,
///    allowing seamless theme toggling at runtime without app restart.
///
/// 4. **MaterialApp Configuration ([MaterialApp.router])**
///    - Uses router variant for advanced navigation using GoRouter.
///    - Configures Material 3 themes (light and dark) via [AppTheme].
///    - Sets up localization for English (India) locale with proper Material
///      localizations for date/time formatting and text directionality.
///
/// 5. **Navigation Layer ([AppRouter])**
///    - Integrates the GoRouter package for declarative, type-safe routing.
///    - Provides deep linking support and complex navigation scenarios.
///
/// 6. **Network Monitoring Layer ([BlocListener])**
///    - Listens to [NetworkCubit] for connectivity status changes.
///    - Displays context-aware SnackBar messages:
///      - When disconnected: shows [AppStrings.noInternetMsg] persistently
///        (duration: 1 day to ensure visibility).
///      - When restored: shows [AppStrings.restoredInternetMsg] with default
///        duration (4 seconds) to confirm reconnection.
///    - Uses `listenWhen` predicate to optimize rebuilds by only triggering
///      when the connection status transitions to/from disconnected.
///
/// **Integration with App Startup:**
///
/// ```dart
/// void main() {
///   AppInitializer.initialize().then((_) {
///     runApp(
///       BlocProvider(
///         create: (_) => NetworkCubit(),
///         child: const MyApp(),
///       ),
///     );
///   });
/// }
/// ```
///
/// The [MyApp] widget expects a [NetworkCubit] to be provided via BlocProvider
/// in the parent widget tree. This ensures network connectivity monitoring is
/// active throughout the app's lifetime.
///
/// **Theme & Localization:**
/// - Light theme: [AppTheme.lightTheme] with Material 3 design system
/// - Dark theme: [AppTheme.darkTheme] with Material 3 design system
/// - Supported locales: English (India) with full Material localizations
/// - Theme mode: Dynamically switches based on [AppTheme.isDarkMode] state
/// - System theme tracking: Automatically syncs with device theme changes
///
/// **Notable Features:**
/// - Centralized SnackBar theme application for consistent transient messages
/// - Network-aware UI that gracefully handles connectivity loss
/// - Responsive layout that adapts to any screen size
/// - Support for real-time theme switching without affecting app state
/// - Automatic system theme synchronization with detailed logging
class MyApp extends StatefulWidget {
  /// Creates an instance of [MyApp].
  ///
  /// The [key] parameter is optional and defaults to null. It is used by the
  /// Flutter framework to identify widgets when rebuilding the widget tree.
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

/// Private state class for [MyApp] that handles theme observation.
///
/// This state class implements [WidgetsBindingObserver] to monitor system
/// theme changes and update the app theme accordingly. It manages the
/// lifecycle of [ThemeObserver] for tracking theme transitions.
class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  /// Theme observer instance for monitoring system theme changes.
  late final ThemeObserver _themeObserver;

  @override
  void initState() {
    super.initState();
    // Initialize theme observer and add this widget as observer
    _themeObserver = ThemeObserver();
    _themeObserver.initialize();
    WidgetsBinding.instance.addObserver(this);

    // Listen to brightness stream and update app theme
    _themeObserver.brightnessStream.listen((brightness) {
      // Update app theme when system theme changes
      final isDark = brightness == Brightness.dark;
      if (AppTheme.isDarkMode.value != isDark) {
        AppTheme.isDarkMode.value = isDark;
        _themeObserver.onThemeApplied(brightness);
      }
    });
  }

  @override
  void didChangePlatformBrightness() {
    super.didChangePlatformBrightness();
    // Notify theme observer when platform brightness changes
    final brightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    _themeObserver.onBrightnessChanged(brightness);
  }

  @override
  void dispose() {
    // Clean up observer and theme observer
    WidgetsBinding.instance.removeObserver(this);
    _themeObserver.dispose();
    super.dispose();
  }

  /// Builds the complete application widget tree with all necessary
  /// configuration.
  ///
  /// This method constructs a layered widget architecture that provides:
  ///
  /// **Layer 1: Responsive Design ([ScreenUtilInit])**
  /// - Initializes the flutter_screenutil package for responsive UI scaling
  /// - All descendant widgets can access responsive sizing via ScreenUtil
  /// methods
  /// - Ensures consistent scaling across different screen sizes and pixel
  /// densities
  ///
  /// **Layer 2: Dynamic Theme Management ([ValueListenableBuilder])**
  /// - Listens to [AppTheme.isDarkMode] for real-time theme preference changes
  /// - Triggers rebuild when user toggles between light and dark modes
  /// - Passes current theme mode value to the MaterialApp for appropriate
  /// styling
  ///
  /// **Layer 3: Material App Configuration ([MaterialApp.router])**
  /// - Configures the app's basic properties (title, theme, localization)
  /// - Uses router variant instead of navigator for advanced routing
  /// capabilities
  /// - Light theme: [AppTheme.lightTheme] with Material 3 design tokens
  /// - Dark theme: [AppTheme.darkTheme] with Material 3 design tokens
  /// - Theme mode: Dynamically switches based on [AppTheme.isDarkMode] state
  /// - Localization delegates: Provides Material localizations for en_IN locale
  ///
  /// **Layer 4: Navigation Configuration (GoRouter)**
  /// - Integrates three required GoRouter delegates:
  ///   - `routeInformationProvider`: Provides route information to the system
  ///   - `routeInformationParser`: Parses route information strings to routes
  ///   - `routerDelegate`: Manages route building and navigation logic
  /// - Enables declarative routing with deep linking support
  ///
  /// **Layer 5: Network Monitoring ([BlocListener])**
  /// - Wraps the child widget tree to monitor connectivity changes globally
  /// - Listens to [NetworkCubit] state changes for connection status updates
  /// - Smart rebuilding: Only triggers when connectivity status changes
  ///   to/from disconnected state via `listenWhen` predicate optimization
  /// - Shows persistent SnackBar when disconnected (1 day duration)
  /// - Shows confirmation SnackBar when connection restored (4 second duration)
  ///
  /// **Widget Tree Structure:**
  /// ```dart
  /// ScreenUtilInit
  ///   └─ ValueListenableBuilder (AppTheme.isDarkMode)
  ///       └─ MaterialApp.router
  ///           └─ BlocListener<NetworkCubit, NetworkStatus>
  ///               └─ Child widget tree (navigation content)
  /// ```
  ///
  /// **Dependencies:**
  /// - [NetworkCubit] must be provided via BlocProvider at or above MyApp
  /// - [AppTheme] and [AppRouter] must be properly initialized
  /// - [AppStrings] must define `noInternetMsg` and
  /// `restoredInternetMsg`
  ///
  /// Returns a fully configured [Widget] ready for display.
  @override
  Widget build(BuildContext context) {
    // Initialize ScreenUtil to provide responsive design capabilities
    return ScreenUtilInit(
      builder: (_, child) {
        // MaterialApp.router is used for a more complex routing configuration
        return ValueListenableBuilder(
          valueListenable: AppTheme.isDarkMode,
          builder: (context, value, child) {
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              // Localization configuration
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
              ],
              supportedLocales: const [Locale('en', 'IN')],
              locale: const Locale('en', 'IN'),

              // App title displayed in the app switcher/task cubit
              title: AppStrings.appName,

              // Light Theme configuration using AppTheme class
              theme: value ? AppTheme.darkTheme : AppTheme.lightTheme,
              // Theme mode configuration using AppTheme class
              themeMode: value ? ThemeMode.dark : ThemeMode.light,

              // Router configuration using the GoRouter package
              routeInformationProvider:
                  AppRouter.router.routeInformationProvider,
              routeInformationParser: AppRouter.router.routeInformationParser,
              routerDelegate: AppRouter.router.routerDelegate,
              builder: (context, child) {
                return BlocListener<NetworkCubit, NetworkStatus>(
                  listenWhen: (previous, current) =>
                      previous.status == ConnectivityStatus.disconnected ||
                      current.status == ConnectivityStatus.disconnected,
                  listener: (context, state) {
                    if (state ==
                        const NetworkStatus(ConnectivityStatus.disconnected)) {
                      AppWidgets.customSnackBar(
                        context: context,
                        text: AppStrings.noInternetMsg,
                        duration: const Duration(days: 1),
                      );
                    } else {
                      AppWidgets.customSnackBar(
                        context: context,
                        text: AppStrings.restoredInternetMsg,
                      );
                    }
                  },
                  child: child,
                );
              },
            );
          },
        );
      },
    );
  }
}
