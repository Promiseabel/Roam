// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_create_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventCreateParams _$EventCreateParamsFromJson(Map<String, dynamic> json) =>
    _EventCreateParams(
      name: json['name'] as String,
      vibe: json['vibe'] as String,
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      radius: (json['radius'] as num).toDouble(),
      visibility: json['visibility'] as String,
      venueId: json['venueId'] as String?,
      venueName: json['venueName'] as String?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$EventCreateParamsToJson(_EventCreateParams instance) =>
    <String, dynamic>{
      'name': instance.name,
      'vibe': instance.vibe,
      'durationMinutes': instance.durationMinutes,
      'radius': instance.radius,
      'visibility': instance.visibility,
      'venueId': instance.venueId,
      'venueName': instance.venueName,
      'description': instance.description,
    };
