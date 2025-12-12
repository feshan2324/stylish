import 'package:stylish/core/constants/exports.dart';

/// Custom theme observer for tracking and monitoring theme changes in the
/// Stylish application.
///
/// This class provides detailed logging for theme changes by monitoring the
/// system brightness and theme mode transitions. It uses Flutter's
/// [WidgetsBindingObserver] to detect platform brightness changes and streams
/// to broadcast theme updates throughout the application.
///
/// The observer logs detailed information including:
/// - Current theme mode (light, dark, system)
/// - System brightness changes
/// - Timestamp of theme transitions
/// - Theme state for debugging
///
/// This is useful for:
/// - Debugging theme-related issues during development
/// - Understanding user theme preferences and transitions
/// - Tracking theme changes for analytics
/// - Ensuring proper theme application across the app
///
/// The logs are only printed in debug mode and include meaningful titles with
/// emojis for easy visual identification in the console.
///
/// Usage:
/// ```dart
/// class MyApp extends StatefulWidget {
///   @override
///   State<MyApp> createState() => _MyAppState();
/// }
///
/// class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
///   final _themeObserver = ThemeObserver();
///
///   @override
///   void initState() {
///     super.initState();
///     WidgetsBinding.instance.addObserver(this);
///     _themeObserver.initialize();
///   }
///
///   @override
///   void didChangePlatformBrightness() {
///     _themeObserver.onBrightnessChanged(
///       WidgetsBinding.instance.platformDispatcher.platformBrightness,
///     );
///   }
/// }
/// ```
class ThemeObserver {
  /// Stream controller for broadcasting theme changes.
  final StreamController<Brightness> _brightnessController =
      StreamController<Brightness>.broadcast();

  /// Current brightness cached for comparison.
  Brightness? _currentBrightness;

  /// Stream of brightness changes.
  ///
  /// Emits [Brightness] values whenever the system theme changes.
  /// Listeners can subscribe to this stream to react to theme changes.
  Stream<Brightness> get brightnessStream => _brightnessController.stream;

  /// Current cached brightness value.
  Brightness? get currentBrightness => _currentBrightness;

  /// Initializes the theme observer and logs the current system theme.
  ///
  /// Should be called during app initialization to establish the initial
  /// theme state and begin monitoring for changes.
  void initialize() {
    final brightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    _currentBrightness = brightness;

    final themeMode = brightness == Brightness.dark ? 'Dark' : 'Light';
    debugPrint(
      '🎨 [THEME_INIT] Initial theme mode: $themeMode | '
      'System brightness: ${brightness.name}',
    );
  }

  /// Called when the platform brightness changes.
  ///
  /// This method is invoked by [WidgetsBindingObserver.didChangePlatformBrightness]
  /// when the system theme changes (e.g., user switches between light and dark
  /// mode in system settings).
  ///
  /// Parameters:
  /// - [newBrightness]: The new system brightness value
  void onBrightnessChanged(Brightness newBrightness) {
    if (_currentBrightness != newBrightness) {
      final oldTheme = _currentBrightness == Brightness.dark ? 'Dark' : 'Light';
      final newTheme = newBrightness == Brightness.dark ? 'Dark' : 'Light';

      _currentBrightness = newBrightness;
      _brightnessController.add(newBrightness);

      debugPrint(
        '🌓 [THEME_CHANGE] Theme switched: $oldTheme → $newTheme | '
        'Brightness: ${newBrightness.name}',
      );
    }
  }

  /// Manually sets the theme mode and logs the change.
  ///
  /// This method can be called when the app programmatically changes the
  /// theme (not triggered by system settings).
  ///
  /// Parameters:
  /// - [themeMode]: The new theme mode being applied
  void onThemeModeChanged(ThemeMode themeMode) {
    final theme = themeMode == ThemeMode.dark
        ? 'Dark'
        : themeMode == ThemeMode.light
        ? 'Light'
        : 'System';

    debugPrint(
      '🎭 [THEME_MODE] Theme mode changed: $theme | '
      'Mode: ${themeMode.name}',
    );
  }

  /// Logs when the app theme is applied or rebuilt.
  ///
  /// Useful for tracking when theme changes actually take effect in the UI.
  ///
  /// Parameters:
  /// - [brightness]: The brightness being applied
  /// - [isSystemTheme]: Whether this is based on system settings
  void onThemeApplied(Brightness brightness, {bool isSystemTheme = true}) {
    final theme = brightness == Brightness.dark ? 'Dark' : 'Light';
    final source = isSystemTheme ? 'System' : 'Manual';

    debugPrint(
      '✨ [THEME_APPLIED] $theme theme applied | '
      'Source: $source | Brightness: ${brightness.name}',
    );
  }

  /// Disposes the theme observer and closes the stream controller.
  ///
  /// Should be called when the observer is no longer needed to prevent
  /// memory leaks. Typically called in the dispose method of the widget
  /// using this observer.
  void dispose() {
    debugPrint('🔚 [THEME_DISPOSE] Theme observer disposed');
    _brightnessController.close();
  }
}
