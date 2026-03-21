import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'blocked_user_model.freezed.dart';
part 'blocked_user_model.g.dart';

/// A user that has been blocked by the current user.
///
/// Stored in users/{uid}/blockedUsers/{blockedUserId} subcollection.
@freezed
abstract class BlockedUserModel with _$BlockedUserModel {
  const factory BlockedUserModel({
    required String blockedUserId,
    required DateTime blockedAt,
    String? blockedUserName,
    String? blockedUserPhotoUrl,
  }) = _BlockedUserModel;

  factory BlockedUserModel.fromJson(Map<String, dynamic> json) =>
      _$BlockedUserModelFromJson(json);
}

/// Firestore conversion extensions for [BlockedUserModel].
extension BlockedUserModelFirestore on BlockedUserModel {
  /// Creates a [BlockedUserModel] from a Firestore [DocumentSnapshot].
  static BlockedUserModel fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data()!;
    return BlockedUserModel(
      blockedUserId: doc.id,
      blockedUserName: data['blockedUserName'] as String?,
      blockedUserPhotoUrl: data['blockedUserPhotoUrl'] as String?,
      blockedAt: (data['blockedAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }
}
