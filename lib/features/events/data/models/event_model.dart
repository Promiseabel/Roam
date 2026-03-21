import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_model.freezed.dart';
part 'event_model.g.dart';

/// Converts [GeoPoint] to/from JSON for Freezed serialization.
class GeoPointConverter implements JsonConverter<GeoPoint?, Map<String, dynamic>?> {
  const GeoPointConverter();

  @override
  GeoPoint? fromJson(Map<String, dynamic>? json) {
    if (json == null) return null;
    return GeoPoint(
      (json['latitude'] as num).toDouble(),
      (json['longitude'] as num).toDouble(),
    );
  }

  @override
  Map<String, dynamic>? toJson(GeoPoint? geoPoint) {
    if (geoPoint == null) return null;
    return {
      'latitude': geoPoint.latitude,
      'longitude': geoPoint.longitude,
    };
  }
}

/// A user-created social event at or near a venue.
///
/// Events are discoverable on the map and auto-expire after their duration.
/// Schema matches SDD Section 3.8.
@freezed
abstract class EventModel with _$EventModel {
  const factory EventModel({
    required String id,
    required String creatorId,
    required String name,
    required String vibe,
    required double radius,
    required String visibility,
    required String status,
    required int attendeeCount,
    required List<String> attendeeIds,
    required String creatorName,
    required DateTime startsAt,
    required DateTime expiresAt,
    required DateTime createdAt,
    String? venueId,
    String? description,
    String? creatorPhotoUrl,
    String? venueName,
    @GeoPointConverter() GeoPoint? venueLocation,
    DateTime? deletedAt,
  }) = _EventModel;

  factory EventModel.fromJson(Map<String, dynamic> json) =>
      _$EventModelFromJson(json);
}

/// Firestore serialization for [EventModel].
extension EventModelFirestore on EventModel {
  /// Creates an [EventModel] from a Firestore document snapshot.
  static EventModel fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data()!;
    return EventModel(
      id: doc.id,
      creatorId: data['creatorId'] as String? ?? '',
      venueId: data['venueId'] as String?,
      name: data['name'] as String? ?? '',
      description: data['description'] as String?,
      vibe: data['vibe'] as String? ?? '',
      radius: (data['radius'] as num?)?.toDouble() ?? 500,
      visibility: data['visibility'] as String? ?? 'public',
      status: data['status'] as String? ?? 'active',
      attendeeCount: data['attendeeCount'] as int? ?? 0,
      attendeeIds:
          List<String>.from(data['attendeeIds'] as List? ?? []),
      creatorName: data['creatorName'] as String? ?? '',
      creatorPhotoUrl: data['creatorPhotoUrl'] as String?,
      venueName: data['venueName'] as String?,
      venueLocation: data['venueLocation'] as GeoPoint?,
      startsAt: (data['startsAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      expiresAt: (data['expiresAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      deletedAt: (data['deletedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Converts this model to a Firestore create map.
  Map<String, dynamic> toCreateMap() {
    return {
      'creatorId': creatorId,
      'venueId': venueId,
      'name': name,
      if (description != null) 'description': description,
      'vibe': vibe,
      'radius': radius,
      'visibility': visibility,
      'status': 'active',
      'attendeeCount': attendeeCount,
      'attendeeIds': attendeeIds,
      'creatorName': creatorName,
      'creatorPhotoUrl': creatorPhotoUrl,
      'venueName': venueName,
      'venueLocation': venueLocation,
      'startsAt': Timestamp.fromDate(startsAt),
      'expiresAt': Timestamp.fromDate(expiresAt),
      'createdAt': FieldValue.serverTimestamp(),
      'deletedAt': null,
    };
  }
}

/// Computed helpers for [EventModel].
extension EventModelHelpers on EventModel {
  /// Whether this event is currently active.
  bool get isActive => status == 'active';

  /// Whether this event has expired.
  bool get isExpired => status == 'expired';

  /// Whether this event was cancelled.
  bool get isCancelled => status == 'cancelled';

  /// Whether this event has been soft-deleted.
  bool get isDeleted => deletedAt != null;

  /// Time remaining until the event expires.
  Duration get timeRemaining {
    final remaining = expiresAt.difference(DateTime.now());
    return remaining.isNegative ? Duration.zero : remaining;
  }

  /// Whether the event is at max capacity (50 attendees).
  bool get isFull => attendeeCount >= 50;
}
