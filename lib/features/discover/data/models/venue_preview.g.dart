// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'venue_preview.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VenuePreview _$VenuePreviewFromJson(Map<String, dynamic> json) =>
    _VenuePreview(
      placeId: json['placeId'] as String,
      name: json['name'] as String,
      address: json['address'] as String,
      distance: (json['distance'] as num?)?.toDouble(),
      checkInCount: (json['checkInCount'] as num?)?.toInt() ?? 0,
      hasActiveEvent: json['hasActiveEvent'] as bool? ?? false,
      photoUrl: json['photoUrl'] as String?,
    );

Map<String, dynamic> _$VenuePreviewToJson(_VenuePreview instance) =>
    <String, dynamic>{
      'placeId': instance.placeId,
      'name': instance.name,
      'address': instance.address,
      'distance': instance.distance,
      'checkInCount': instance.checkInCount,
      'hasActiveEvent': instance.hasActiveEvent,
      'photoUrl': instance.photoUrl,
    };
