import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/errors/app_exception.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/privacy/data/repositories/block_repository.dart';
import 'package:roam/features/privacy/logic/blocked_users_state.dart';

/// Cubit managing the blocked users list.
///
/// Subscribes to a real-time stream of blocked users from the repository.
@injectable
class BlockedUsersCubit extends Cubit<BlockedUsersState> {
  BlockedUsersCubit(this._blockRepository)
      : super(const BlockedUsersState.initial());

  final BlockRepository _blockRepository;
  StreamSubscription<dynamic>? _subscription;

  static const String _tag = 'BlockedUsersCubit';

  /// Starts listening to the blocked users stream.
  void start() {
    emit(const BlockedUsersState.loading());

    unawaited(_subscription?.cancel());
    _subscription = _blockRepository.getBlockedUsers().listen(
      (blockedUsers) {
        emit(BlockedUsersState.loaded(blockedUsers: blockedUsers));
      },
      onError: (Object error) {
        AppLogger.error(
          'Blocked users stream error: $error',
          tag: _tag,
          error: error,
        );
        final message = error is AppException
            ? error.userFriendlyMessage
            : 'Failed to load blocked users.';
        emit(BlockedUsersState.error(message));
      },
    );
  }

  /// Unblocks a user by their ID.
  Future<void> unblock(String blockedUserId) async {
    try {
      await _blockRepository.unblockUser(blockedUserId);
      AppLogger.info('Unblocked user $blockedUserId', tag: _tag);
    } on AppException catch (e) {
      AppLogger.error(
        'Unblock failed: ${e.userFriendlyMessage}',
        tag: _tag,
        error: e,
      );
      emit(BlockedUsersState.error(e.userFriendlyMessage));
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
