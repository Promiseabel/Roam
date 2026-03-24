import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform;

/// Build-time environment, set via `--dart-define=ENV=dev|staging|prod`.
enum Environment {
  dev,
  staging,
  prod;

  /// Parses the compile-time ENV string. Falls back to [dev].
  static Environment fromString(String value) => switch (value) {
        'staging' => Environment.staging,
        'prod' => Environment.prod,
        _ => Environment.dev,
      };
}

/// Centralised, environment-aware configuration.
///
/// The active environment is determined by `--dart-define=ENV=<value>` at
/// build time and defaults to [Environment.dev].
abstract final class EnvConfig {
  // ---------------------------------------------------------------------------
  // Compile-time constants
  // ---------------------------------------------------------------------------

  /// Raw ENV string from `--dart-define`.
  static const _envString = String.fromEnvironment('ENV', defaultValue: 'dev');

  /// Current environment.
  static final Environment environment = Environment.fromString(_envString);

  /// Convenience getters.
  static bool get isDev => environment == Environment.dev;
  static bool get isStaging => environment == Environment.staging;
  static bool get isProd => environment == Environment.prod;

  /// Human-readable label (e.g. for debug banners).
  static String get label => environment.name.toUpperCase();

  // ---------------------------------------------------------------------------
  // Firebase options per environment
  // ---------------------------------------------------------------------------

  /// Returns the [FirebaseOptions] for the current platform and environment.
  static FirebaseOptions get firebaseOptions {
    final platform = defaultTargetPlatform;
    return switch (environment) {
      Environment.dev => _devOptions(platform),
      Environment.staging => _stagingOptions(platform),
      Environment.prod => _prodOptions(platform),
    };
  }

  // -- Dev (roam-68cc8 — the existing project) --------------------------------

  static FirebaseOptions _devOptions(TargetPlatform platform) =>
      switch (platform) {
        TargetPlatform.android => const FirebaseOptions(
            apiKey: 'AIzaSyBpzoOgDEyzmyhrsK05olslraWgaJ_xNrs',
            appId: '1:427768072409:android:4cd2840e566681a02c16c8',
            messagingSenderId: '427768072409',
            projectId: 'roam-68cc8',
            storageBucket: 'roam-68cc8.firebasestorage.app',
          ),
        TargetPlatform.iOS => const FirebaseOptions(
            apiKey: 'AIzaSyCDRSpmg1_xvxkgg8YfYGXZpEcQWBO_xcc',
            appId: '1:427768072409:ios:dd27509fe4d7e24b2c16c8',
            messagingSenderId: '427768072409',
            projectId: 'roam-68cc8',
            storageBucket: 'roam-68cc8.firebasestorage.app',
            iosBundleId: 'com.roamapp.roam.dev',
          ),
        _ => throw UnsupportedError('Platform $platform is not supported.'),
      };

  // -- Staging (roam-staging — placeholder until project is created) ----------

  static FirebaseOptions _stagingOptions(TargetPlatform platform) {
    // TODO(env): Replace this method body with real staging Firebase
    // credentials once the roam-staging project is created in Firebase Console.
    throw UnsupportedError(
      'Staging Firebase credentials have not been configured yet.\n'
      'Create the roam-staging project in Firebase Console, then update '
      'EnvConfig._stagingOptions() with the real credentials.',
    );
  }

  // -- Prod (roam-prod — placeholder until project is created) ----------------

  static FirebaseOptions _prodOptions(TargetPlatform platform) {
    // TODO(env): Replace this method body with real production Firebase
    // credentials once the roam-prod project is created in Firebase Console.
    throw UnsupportedError(
      'Production Firebase credentials have not been configured yet.\n'
      'Create the roam-prod project in Firebase Console, then update '
      'EnvConfig._prodOptions() with the real credentials.',
    );
  }
}
