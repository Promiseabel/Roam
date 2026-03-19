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
/// - Auth: 9099
/// - Firestore: 8080
/// - Storage: 9199
abstract final class EmulatorService {
  static const _tag = 'EmulatorService';

  /// The host used to reach the emulators.
  /// Android emulator uses 10.0.2.2 to reach the host machine;
  /// iOS simulator and desktop use localhost.
  static String get _host => Platform.isAndroid ? '10.0.2.2' : 'localhost';

  /// Call once during app startup, after `Firebase.initializeApp`.
  static Future<void> connectIfEnabled() async {
    if (!_useEmulators) return;

    AppLogger.info('Connecting to Firebase emulators...', tag: _tag);

    await FirebaseAuth.instance.useAuthEmulator(_host, 9099);
    FirebaseFirestore.instance.useFirestoreEmulator(_host, 8080);
    await FirebaseStorage.instance.useStorageEmulator(_host, 9199);

    AppLogger.info('Connected to Firebase emulators', tag: _tag);
  }
}
