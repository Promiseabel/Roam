import 'dart:async' show StreamSubscription, unawaited;

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/firebase_constants.dart';
import 'package:roam/core/services/auth_service.dart';
import 'package:roam/core/services/firebase_service.dart';
import 'package:roam/core/utils/app_logger.dart';

/// Tracks the count of pending incoming collabs for badge display.
///
/// Subscribes to collabs where `userIds` contains the current user and
/// `status` is `'pending'`, then filters client-side to exclude collabs
/// proposed by the current user (only incoming proposals count).
@injectable
class CollabBadgeCubit extends Cubit<int> {
  CollabBadgeCubit(this._firebaseService, this._authService) : super(0);

  final FirebaseService _firebaseService;
  final AuthService _authService;
  StreamSubscription<int>? _subscription;

  static const String _tag = 'CollabBadgeCubit';

  /// Begin listening for pending incoming collab count.
  void start() {
    final uid = _authService.currentUser?.uid;
    if (uid == null) return;

    unawaited(_subscription?.cancel());
    _subscription = _firebaseService.firestore
        .collection(FirebaseConstants.collabsCollection)
        .where('userIds', arrayContains: uid)
        .where('status', isEqualTo: 'pending')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .where((doc) => doc.data()['proposerId'] != uid)
            .where((doc) => doc.data()['deletedAt'] == null)
            .length,)
        .listen(
      (count) {
        AppLogger.debug('Collab badge count: $count', tag: _tag);
        emit(count);
      },
      onError: (Object error) {
        AppLogger.error(
          'Collab badge stream error: $error',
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
