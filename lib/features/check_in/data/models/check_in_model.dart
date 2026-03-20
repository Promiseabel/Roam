import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'check_in_model.freezed.dart';
part 'check_in_model.g.dart';

/// Represents a user's active check-in at a venue.
///
/// Document ID is auto-generated. One active check-in per user at a time.
@freezed
abstract class CheckInModel with _$CheckInModel {
  const factory CheckInModel({
    required String id,
    required String userId,
    required String venueId,
    required String vibe,
    required String status,
    required String venueName,
    required String userName,
    required DateTime checkedInAt,
    required DateTime expiresAt,
    String? eventId,
    String? userPhotoUrl,
    DateTime? checkedOutAt,
    DateTime? deletedAt,
  }) = _CheckInModel;

  factory CheckInModel.fromJson(Map<String, dynamic> json) =>
      _$CheckInModelFromJson(json);
}

/// Firestore conversion extensions for [CheckInModel].
extension CheckInModelFirestore on CheckInModel {
  /// Creates a [CheckInModel] from a Firestore [DocumentSnapshot].
  static CheckInModel fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data()!;
    return CheckInModel(
      id: doc.id,
      userId: data['userId'] as String? ?? '',
      venueId: data['venueId'] as String? ?? '',
      eventId: data['eventId'] as String?,
      vibe: data['vibe'] as String? ?? '',
      status: data['status'] as String? ?? 'active',
      venueName: data['venueName'] as String? ?? '',
      userName: data['userName'] as String? ?? '',
      userPhotoUrl: data['userPhotoUrl'] as String?,
      checkedInAt: (data['checkedInAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      expiresAt: (data['expiresAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      checkedOutAt: (data['checkedOutAt'] as Timestamp?)?.toDate(),
      deletedAt: (data['deletedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Converts to a Firestore-compatible map for document creation.
  ///
  /// Uses [FieldValue.serverTimestamp] for checkedInAt.
  Map<String, dynamic> toCreateMap() {
    return {
      'userId': userId,
      'venueId': venueId,
      if (eventId != null) 'eventId': eventId,
      'vibe': vibe,
      'status': 'active',
      'venueName': venueName,
      'userName': userName,
      if (userPhotoUrl != null) 'userPhotoUrl': userPhotoUrl,
      'checkedInAt': FieldValue.serverTimestamp(),
      'expiresAt': Timestamp.fromDate(expiresAt),
      'checkedOutAt': null,
      'deletedAt': null,
    };
  }

  /// Converts to a Firestore-compatible map for updates.
  Map<String, dynamic> toUpdateMap() {
    return {
      'vibe': vibe,
      'status': status,
      if (userPhotoUrl != null) 'userPhotoUrl': userPhotoUrl,
    };
  }
}
