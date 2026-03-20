// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'venue_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VenueModel _$VenueModelFromJson(Map<String, dynamic> json) => _VenueModel(
      placeId: json['placeId'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      lastRefreshedAt: DateTime.parse(json['lastRefreshedAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      types:
          (json['types'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      photoReference: json['photoReference'] as String?,
      activeCheckInCount: (json['activeCheckInCount'] as num?)?.toInt() ?? 0,
      viewportNeLat: (json['viewportNeLat'] as num?)?.toDouble(),
      viewportNeLng: (json['viewportNeLng'] as num?)?.toDouble(),
      viewportSwLat: (json['viewportSwLat'] as num?)?.toDouble(),
      viewportSwLng: (json['viewportSwLng'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$VenueModelToJson(_VenueModel instance) =>
    <String, dynamic>{
      'placeId': instance.placeId,
      'name': instance.name,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'lastRefreshedAt': instance.lastRefreshedAt.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'types': instance.types,
      'photoReference': instance.photoReference,
      'activeCheckInCount': instance.activeCheckInCount,
      'viewportNeLat': instance.viewportNeLat,
      'viewportNeLng': instance.viewportNeLng,
      'viewportSwLat': instance.viewportSwLat,
      'viewportSwLng': instance.viewportSwLng,
    };
