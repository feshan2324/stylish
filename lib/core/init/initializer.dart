import 'package:stylish/core/constants/exports.dart';

/// Class responsible for initializing the application.
class AppInitializer {
  const AppInitializer._();

  /// Initializes the application by ensuring Flutter widgets are initialized,
  /// configuring the app environment, initializing dependencies, ensuring
  /// screen size, setting up a custom Bloc observer for logging Bloc events and
  /// state changes and initializing dotenv to read/access variable.
  static Future<void> initialize() async {
    // Ensure Flutter widgets are initialized.
    WidgetsFlutterBinding.ensureInitialized();
    // Ensure screen size is initialized for responsive design.
    await ScreenUtil.ensureScreenSize();
  }
}
