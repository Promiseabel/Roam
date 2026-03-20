import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'collab_model.freezed.dart';
part 'collab_model.g.dart';

/// A proposed meetup between two users who have a mutual wave.
///
/// Chat is unlocked only when status is `confirmed` or `active`.
/// Schema matches SDD Section 3.6 exactly.
@freezed
abstract class CollabModel with _$CollabModel {
  const factory CollabModel({
    required String id,
    required List<String> userIds,
    required String proposerId,
    required String waveId,
    required String where,
    required String when,
    required String format,
    required String status,
    required String proposerName,
    required String recipientName,
    required String chatId,
    required DateTime createdAt,
    required DateTime updatedAt,
    String? note,
    String? proposerPhotoUrl,
    String? recipientPhotoUrl,
    String? lastMessageText,
    DateTime? lastMessageAt,
    DateTime? confirmedAt,
    DateTime? deletedAt,
  }) = _CollabModel;

  factory CollabModel.fromJson(Map<String, dynamic> json) =>
      _$CollabModelFromJson(json);
}

/// Firestore serialization for [CollabModel].
extension CollabModelFirestore on CollabModel {
  /// Creates a [CollabModel] from a Firestore document snapshot.
  static CollabModel fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data()!;
    return CollabModel(
      id: doc.id,
      userIds: List<String>.from(data['userIds'] as List? ?? []),
      proposerId: data['proposerId'] as String? ?? '',
      waveId: data['waveId'] as String? ?? '',
      where: data['where'] as String? ?? '',
      when: data['when'] as String? ?? '',
      format: data['format'] as String? ?? 'other',
      status: data['status'] as String? ?? 'pending',
      proposerName: data['proposerName'] as String? ?? '',
      recipientName: data['recipientName'] as String? ?? '',
      chatId: data['chatId'] as String? ?? doc.id,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      note: data['note'] as String?,
      proposerPhotoUrl: data['proposerPhotoUrl'] as String?,
      recipientPhotoUrl: data['recipientPhotoUrl'] as String?,
      lastMessageText: data['lastMessageText'] as String?,
      lastMessageAt: (data['lastMessageAt'] as Timestamp?)?.toDate(),
      confirmedAt: (data['confirmedAt'] as Timestamp?)?.toDate(),
      deletedAt: (data['deletedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Converts this model to a Firestore create map.
  Map<String, dynamic> toCreateMap() {
    return {
      'userIds': userIds,
      'proposerId': proposerId,
      'waveId': waveId,
      'where': where,
      'when': when,
      'format': format,
      'status': 'pending',
      'proposerName': proposerName,
      'proposerPhotoUrl': proposerPhotoUrl,
      'recipientName': recipientName,
      'recipientPhotoUrl': recipientPhotoUrl,
      'chatId': chatId,
      if (note != null) 'note': note,
      'lastMessageText': null,
      'lastMessageAt': null,
      'confirmedAt': null,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
      'deletedAt': null,
    };
  }
}

/// Computed helpers for [CollabModel].
extension CollabModelHelpers on CollabModel {
  /// Returns the user ID of the recipient (the user who is NOT the proposer).
  String get recipientId =>
      userIds.firstWhere((id) => id != proposerId, orElse: () => '');

  /// Whether this collab is pending confirmation.
  bool get isPending => status == 'pending';

  /// Whether this collab has been confirmed.
  bool get isConfirmed => status == 'confirmed';

  /// Whether this collab is currently active (time has arrived).
  bool get isActive => status == 'active';

  /// Whether this collab is in a terminal state.
  bool get isDone =>
      status == 'completed' || status == 'declined' || status == 'cancelled';

  /// Whether chat is enabled (confirmed or active collabs).
  bool get isChatEnabled => isConfirmed || isActive;
}
