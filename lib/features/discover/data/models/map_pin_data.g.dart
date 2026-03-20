// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_pin_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MapPinData _$MapPinDataFromJson(Map<String, dynamic> json) => _MapPinData(
      placeId: json['placeId'] as String,
      name: json['name'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      checkInCount: (json['checkInCount'] as num?)?.toInt() ?? 0,
      isEvent: json['isEvent'] as bool? ?? false,
      vibeEmoji: json['vibeEmoji'] as String?,
    );

Map<String, dynamic> _$MapPinDataToJson(_MapPinData instance) =>
    <String, dynamic>{
      'placeId': instance.placeId,
      'name': instance.name,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'checkInCount': instance.checkInCount,
      'isEvent': instance.isEvent,
      'vibeEmoji': instance.vibeEmoji,
    };
