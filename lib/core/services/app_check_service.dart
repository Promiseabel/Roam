import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:roam/config/env_config.dart';
import 'package:roam/core/utils/app_logger.dart';

/// Initialises Firebase App Check with the appropriate provider for the
/// current platform and environment.
///
/// - **Dev / Staging**: Uses the debug provider so emulator and simulator
///   builds are not blocked.
/// - **Prod**: Uses DeviceCheck (iOS) and Play Integrity (Android).
///
/// Called directly in `main()` before DI setup since App Check must be
/// active before any Firebase calls.
abstract final class AppCheckService {
  static const String _tag = 'AppCheckService';

  /// Call once during app startup, after `Firebase.initializeApp`.
  static Future<void> initialize() async {
    try {
      if (EnvConfig.isProd) {
        // Production: uses default providers (Play Integrity + DeviceCheck).
        await FirebaseAppCheck.instance.activate();
      } else {
        // Dev / Staging: debug providers for simulator and emulator.
        await FirebaseAppCheck.instance.activate(
          providerAndroid: const AndroidDebugProvider(),
          providerApple: const AppleDebugProvider(),
        );
      }

      AppLogger.info(
        'App Check activated (env=${EnvConfig.label})',
        tag: _tag,
      );
    } on Exception catch (e, s) {
      AppLogger.error(
        'App Check activation failed: $e',
        tag: _tag,
        error: e,
        stackTrace: s,
      );
    }
  }
}
