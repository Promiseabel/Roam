import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'wave_model.freezed.dart';
part 'wave_model.g.dart';

/// A wave interaction between two users at a venue.
///
/// Waves are ephemeral (2hr TTL for non-mutual), venue-scoped signals
/// of interest. Mutual waves unlock the ability to propose a Collab.
@freezed
abstract class WaveModel with _$WaveModel {
  const factory WaveModel({
    required String id,
    required String fromUserId,
    required String toUserId,
    required String venueId,
    required String status,
    required String fromUserName,
    required String toUserName,
    required String venueName,
    required DateTime createdAt,
    required DateTime expiresAt,
    String? fromUserPhotoUrl,
    String? toUserPhotoUrl,
    DateTime? mutualAt,
    DateTime? deletedAt,
  }) = _WaveModel;

  factory WaveModel.fromJson(Map<String, dynamic> json) =>
      _$WaveModelFromJson(json);
}

/// Computed properties for [WaveModel].
extension WaveModelHelpers on WaveModel {
  /// Whether this wave has expired (non-mutual, past expiresAt).
  bool get isExpired =>
      status != 'mutual' && DateTime.now().isAfter(expiresAt);

  /// Whether this wave is mutual.
  bool get isMutual => status == 'mutual';

  /// Time remaining until expiry (zero if expired or mutual).
  Duration get timeRemaining {
    if (isMutual) return Duration.zero;
    final remaining = expiresAt.difference(DateTime.now());
    return remaining.isNegative ? Duration.zero : remaining;
  }
}

/// Firestore conversion extensions for [WaveModel].
extension WaveModelFirestore on WaveModel {
  /// Creates a [WaveModel] from a Firestore [DocumentSnapshot].
  static WaveModel fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data()!;
    return WaveModel(
      id: doc.id,
      fromUserId: data['fromUserId'] as String? ?? '',
      toUserId: data['toUserId'] as String? ?? '',
      venueId: data['venueId'] as String? ?? '',
      status: data['status'] as String? ?? 'sent',
      fromUserName: data['fromUserName'] as String? ?? '',
      fromUserPhotoUrl: data['fromUserPhotoUrl'] as String?,
      toUserName: data['toUserName'] as String? ?? '',
      toUserPhotoUrl: data['toUserPhotoUrl'] as String?,
      venueName: data['venueName'] as String? ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      expiresAt: (data['expiresAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      mutualAt: (data['mutualAt'] as Timestamp?)?.toDate(),
      deletedAt: (data['deletedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Converts to a Firestore-compatible map for document creation.
  ///
  /// Uses `FieldValue.serverTimestamp()` for createdAt.
  Map<String, dynamic> toCreateMap() {
    return {
      'fromUserId': fromUserId,
      'toUserId': toUserId,
      'venueId': venueId,
      'status': 'sent',
      'fromUserName': fromUserName,
      'fromUserPhotoUrl': fromUserPhotoUrl,
      'toUserName': toUserName,
      'toUserPhotoUrl': toUserPhotoUrl,
      'venueName': venueName,
      'createdAt': FieldValue.serverTimestamp(),
      'expiresAt': Timestamp.fromDate(expiresAt),
      'mutualAt': null,
      'deletedAt': null,
    };
  }
}
