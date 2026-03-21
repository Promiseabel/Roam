import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/privacy/data/models/blocked_user_model.dart';

part 'blocked_users_state.freezed.dart';

/// States for the blocked users list.
@freezed
sealed class BlockedUsersState with _$BlockedUsersState {
  const factory BlockedUsersState.initial() = _Initial;
  const factory BlockedUsersState.loading() = _Loading;
  const factory BlockedUsersState.loaded({
    required List<BlockedUserModel> blockedUsers,
  }) = _Loaded;
  const factory BlockedUsersState.error(String message) = _Error;
}
