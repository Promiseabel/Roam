import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// Roam user profile model.
///
/// Document ID in Firestore is the Firebase Auth UID.
/// Timestamps are stored as Firestore `Timestamp` and converted to `DateTime`.
@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required String uid,
    required String firstName,
    required String phoneNumber,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? photoUrl,
    String? bannerUrl,
    String? bio,
    @Default([]) List<String> vibes,
    @Default([]) List<String> privacyFilter,
    String? fcmToken,
    @Default(false) bool isOnboarded,
    String? activeCheckInId,
    DateTime? deletedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

/// Firestore conversion extensions for [UserModel].
extension UserModelFirestore on UserModel {
  /// Creates a [UserModel] from a Firestore [DocumentSnapshot].
  ///
  /// Converts Firestore [Timestamp] fields to [DateTime].
  static UserModel fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data()!;
    return UserModel(
      uid: doc.id,
      firstName: data['firstName'] as String? ?? '',
      photoUrl: data['photoUrl'] as String?,
      bannerUrl: data['bannerUrl'] as String?,
      bio: data['bio'] as String?,
      vibes: (data['vibes'] as List<dynamic>?)?.cast<String>() ?? const [],
      privacyFilter:
          (data['privacyFilter'] as List<dynamic>?)?.cast<String>() ??
              const [],
      phoneNumber: data['phoneNumber'] as String? ?? '',
      fcmToken: data['fcmToken'] as String?,
      isOnboarded: data['isOnboarded'] as bool? ?? false,
      activeCheckInId: data['activeCheckInId'] as String?,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      deletedAt: (data['deletedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Converts this model to a Firestore-compatible map for **document creation**.
  ///
  /// Excludes `uid` (stored as the document ID).
  /// Sets both `createdAt` and `updatedAt` to server timestamps.
  /// For updates, use [toUpdateMap] instead.
  Map<String, dynamic> toCreateMap() {
    return {
      'firstName': firstName,
      'photoUrl': photoUrl,
      'bannerUrl': bannerUrl,
      'bio': bio,
      'vibes': vibes,
      'privacyFilter': privacyFilter,
      'phoneNumber': phoneNumber,
      'fcmToken': fcmToken,
      'isOnboarded': isOnboarded,
      'activeCheckInId': activeCheckInId,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
      'deletedAt': deletedAt,
    };
  }

  /// Returns a map for partial updates. Uses server timestamp for `updatedAt`.
  Map<String, dynamic> toUpdateMap() {
    return {
      'firstName': firstName,
      'photoUrl': photoUrl,
      'bannerUrl': bannerUrl,
      'bio': bio,
      'vibes': vibes,
      'privacyFilter': privacyFilter,
      'fcmToken': fcmToken,
      'isOnboarded': isOnboarded,
      'activeCheckInId': activeCheckInId,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}
