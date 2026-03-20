import 'dart:math' as math;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'venue_model.freezed.dart';
part 'venue_model.g.dart';

/// Roam venue model — cached Google Places data in Firestore.
///
/// Document ID is the Google Place ID (`placeId`).
@freezed
abstract class VenueModel with _$VenueModel {
  const factory VenueModel({
    required String placeId,
    required String name,
    required String address,
    required double latitude,
    required double longitude,
    required DateTime lastRefreshedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default([]) List<String> types,
    String? photoReference,
    @Default(0) int activeCheckInCount,
    // Optional viewport bounds (NE / SW corners).
    double? viewportNeLat,
    double? viewportNeLng,
    double? viewportSwLat,
    double? viewportSwLng,
  }) = _VenueModel;

  factory VenueModel.fromJson(Map<String, dynamic> json) =>
      _$VenueModelFromJson(json);
}

/// Firestore conversion extensions for [VenueModel].
extension VenueModelFirestore on VenueModel {
  /// Creates a [VenueModel] from a Firestore [DocumentSnapshot].
  static VenueModel fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data()!;
    final location = data['location'] as GeoPoint?;
    final viewport = data['viewport'] as Map<String, dynamic>?;

    GeoPoint? viewportNe;
    GeoPoint? viewportSw;
    if (viewport != null) {
      viewportNe = viewport['ne'] as GeoPoint?;
      viewportSw = viewport['sw'] as GeoPoint?;
    }

    return VenueModel(
      placeId: doc.id,
      name: data['name'] as String? ?? '',
      address: data['address'] as String? ?? '',
      latitude: location?.latitude ?? 0,
      longitude: location?.longitude ?? 0,
      types:
          (data['types'] as List<dynamic>?)?.cast<String>() ?? const [],
      photoReference: data['photoReference'] as String?,
      activeCheckInCount: data['activeCheckInCount'] as int? ?? 0,
      lastRefreshedAt:
          (data['lastRefreshedAt'] as Timestamp?)?.toDate() ??
              DateTime.fromMillisecondsSinceEpoch(0),
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      updatedAt: (data['updatedAt'] as Timestamp?)?.toDate() ??
          DateTime.fromMillisecondsSinceEpoch(0),
      viewportNeLat: viewportNe?.latitude,
      viewportNeLng: viewportNe?.longitude,
      viewportSwLat: viewportSw?.latitude,
      viewportSwLng: viewportSw?.longitude,
    );
  }

  /// Converts to a Firestore-compatible map for document creation.
  ///
  /// Stores location as a [GeoPoint] and timestamps as server timestamps.
  Map<String, dynamic> toCreateMap() {
    return {
      'name': name,
      'address': address,
      'location': GeoPoint(latitude, longitude),
      'types': types,
      'photoReference': photoReference,
      'activeCheckInCount': activeCheckInCount,
      'lastRefreshedAt': FieldValue.serverTimestamp(),
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
      if (viewportNeLat != null &&
          viewportNeLng != null &&
          viewportSwLat != null &&
          viewportSwLng != null)
        'viewport': {
          'ne': GeoPoint(viewportNeLat!, viewportNeLng!),
          'sw': GeoPoint(viewportSwLat!, viewportSwLng!),
        },
    };
  }

  /// Converts to a Firestore-compatible map for updates.
  Map<String, dynamic> toUpdateMap() {
    return {
      'name': name,
      'address': address,
      'location': GeoPoint(latitude, longitude),
      'types': types,
      'photoReference': photoReference,
      'lastRefreshedAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
      if (viewportNeLat != null &&
          viewportNeLng != null &&
          viewportSwLat != null &&
          viewportSwLng != null)
        'viewport': {
          'ne': GeoPoint(viewportNeLat!, viewportNeLng!),
          'sw': GeoPoint(viewportSwLat!, viewportSwLng!),
        },
    };
  }

  /// Calculates the distance in meters from this venue to the given
  /// coordinates using the Haversine formula.
  double distanceFrom(double lat, double lng) {
    const earthRadiusMeters = 6371000.0;
    final dLat = _toRadians(lat - latitude);
    final dLng = _toRadians(lng - longitude);
    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_toRadians(latitude)) *
            math.cos(_toRadians(lat)) *
            math.sin(dLng / 2) *
            math.sin(dLng / 2);
    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return earthRadiusMeters * c;
  }

  static double _toRadians(double degrees) => degrees * math.pi / 180;
}
