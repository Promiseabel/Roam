import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:roam/core/utils/app_logger.dart';

/// Whether emulators should be used, controlled via --dart-define.
const _useEmulators = bool.fromEnvironment('USE_EMULATORS');

/// Connects Firebase services to local emulators when [_useEmulators] is true.
///
/// Emulator ports match the configuration in firebase.json:
/// - Auth: 9098
/// - Firestore: 8082
/// - Storage: 9198
abstract final class EmulatorService {
  static const _tag = 'EmulatorService';

  /// Whether the app is running in emulator mode.
  static bool get isEnabled => _useEmulators;

  /// Auth emulator host for REST API calls.
  static String get authHost => _host;

  /// Auth emulator port.
  static const int authPort = 9098;

  /// The host used to reach the emulators.
  /// Android emulator uses 10.0.2.2 to reach the host machine;
  /// iOS simulator and desktop use localhost.
  /// Uses `127.0.0.1` (not `localhost`) to avoid IPv6 resolution issues
  /// on iOS simulator where `localhost` may resolve to `::1` but emulators
  /// only bind to IPv4.
  static String get _host => Platform.isAndroid ? '10.0.2.2' : '127.0.0.1';

  /// Call once during app startup, after `Firebase.initializeApp`.
  static Future<void> connectIfEnabled() async {
    if (!_useEmulators) return;

    AppLogger.info('Connecting to Firebase emulators...', tag: _tag);

    await FirebaseAuth.instance.useAuthEmulator(_host, 9098);
    FirebaseFirestore.instance.useFirestoreEmulator(_host, 8082);
    await FirebaseStorage.instance.useStorageEmulator(_host, 9198);

    AppLogger.info('Connected to Firebase emulators', tag: _tag);
  }
}
