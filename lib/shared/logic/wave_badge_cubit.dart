import 'dart:async' show StreamSubscription, unawaited;

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/firebase_constants.dart';
import 'package:roam/core/services/auth_service.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';

/// Tracks the count of unread received waves for badge display.
///
/// Subscribes to waves where `toUserId` is the current user, `status` is
/// `'sent'`, and `deletedAt` is null. Emits the document count.
@injectable
class WaveBadgeCubit extends Cubit<int> {
  WaveBadgeCubit(this._firebaseService, this._authService) : super(0);

  final FirebaseService _firebaseService;
  final AuthService _authService;
  StreamSubscription<int>? _subscription;

  static const String _tag = 'WaveBadgeCubit';

  /// Begin listening for pending received wave count.
  void start() {
    final uid = _authService.currentUser?.uid;
    if (uid == null) return;

    unawaited(_subscription?.cancel());
    _subscription = _firebaseService.firestore
        .collection(FirebaseConstants.wavesCollection)
        .where('toUserId', isEqualTo: uid)
        .where('status', isEqualTo: 'sent')
        .where('deletedAt', isNull: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.length)
        .listen(
      (count) {
        AppLogger.debug('Wave badge count: $count', tag: _tag);
        emit(count);
      },
      onError: (Object error) {
        AppLogger.error(
          'Wave badge stream error: $error',
          tag: _tag,
          error: error,
        );
      },
    );
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
