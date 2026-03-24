import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/config/env_config.dart';
import 'package:roam/core/utils/app_logger.dart';

/// Wraps Firebase Remote Config with typed accessors for feature flags and
/// configuration values.
///
/// Defaults are baked in so the app works offline on first launch. Remote
/// values override defaults once fetched.
@lazySingleton
class RemoteConfigService {
  RemoteConfigService(this._remoteConfig);

  final FirebaseRemoteConfig _remoteConfig;

  static const String _tag = 'RemoteConfig';

  // ---------------------------------------------------------------------------
  // Keys
  // ---------------------------------------------------------------------------

  static const _keyAgoraAppId = 'agora_app_id';
  static const _keyEnableVideoCalls = 'enable_video_calls';
  static const _keyMaxWavesPerHour = 'max_waves_per_hour';

  // ---------------------------------------------------------------------------
  // Defaults
  // ---------------------------------------------------------------------------

  static const Map<String, dynamic> _defaults = {
    _keyAgoraAppId: '',
    _keyEnableVideoCalls: false,
    _keyMaxWavesPerHour: 10,
  };

  // ---------------------------------------------------------------------------
  // Initialisation
  // ---------------------------------------------------------------------------

  /// Configures Remote Config settings and performs an initial fetch.
  ///
  /// In dev/staging the minimum fetch interval is short (60 s) for rapid
  /// iteration; in prod it uses the default (12 h).
  Future<void> initialize() async {
    try {
      await _remoteConfig.setDefaults(
        _defaults.map((k, v) => MapEntry(k, v as Object)),
      );

      await _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          minimumFetchInterval: EnvConfig.isProd
              ? const Duration(hours: 12)
              : const Duration(seconds: 60),
        ),
      );

      // Fetch and activate in one call.
      await _remoteConfig.fetchAndActivate();

      AppLogger.info(
        'Remote Config initialised '
        '(agora=${agoraAppId.isNotEmpty}, '
        'videoCalls=$isVideoCallsEnabled, '
        'maxWaves=$maxWavesPerHour)',
        tag: _tag,
      );
    } on Exception catch (e, s) {
      AppLogger.error(
        'Remote Config initialisation failed: $e',
        tag: _tag,
        error: e,
        stackTrace: s,
      );
      // Non-fatal — app continues with baked-in defaults.
    }
  }

  // ---------------------------------------------------------------------------
  // Typed accessors
  // ---------------------------------------------------------------------------

  /// Agora App ID for video calling. Empty string if not configured.
  String get agoraAppId => _remoteConfig.getString(_keyAgoraAppId);

  /// Whether video calls are enabled.
  bool get isVideoCallsEnabled => _remoteConfig.getBool(_keyEnableVideoCalls);

  /// Maximum number of waves a user can send per hour.
  int get maxWavesPerHour => _remoteConfig.getInt(_keyMaxWavesPerHour);
}
