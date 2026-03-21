// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventModel _$EventModelFromJson(Map<String, dynamic> json) => _EventModel(
      id: json['id'] as String,
      creatorId: json['creatorId'] as String,
      name: json['name'] as String,
      vibe: json['vibe'] as String,
      radius: (json['radius'] as num).toDouble(),
      visibility: json['visibility'] as String,
      status: json['status'] as String,
      attendeeCount: (json['attendeeCount'] as num).toInt(),
      attendeeIds: (json['attendeeIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      creatorName: json['creatorName'] as String,
      startsAt: DateTime.parse(json['startsAt'] as String),
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      venueId: json['venueId'] as String?,
      description: json['description'] as String?,
      creatorPhotoUrl: json['creatorPhotoUrl'] as String?,
      venueName: json['venueName'] as String?,
      venueLocation: const GeoPointConverter()
          .fromJson(json['venueLocation'] as Map<String, dynamic>?),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$EventModelToJson(_EventModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'creatorId': instance.creatorId,
      'name': instance.name,
      'vibe': instance.vibe,
      'radius': instance.radius,
      'visibility': instance.visibility,
      'status': instance.status,
      'attendeeCount': instance.attendeeCount,
      'attendeeIds': instance.attendeeIds,
      'creatorName': instance.creatorName,
      'startsAt': instance.startsAt.toIso8601String(),
      'expiresAt': instance.expiresAt.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'venueId': instance.venueId,
      'description': instance.description,
      'creatorPhotoUrl': instance.creatorPhotoUrl,
      'venueName': instance.venueName,
      'venueLocation': const GeoPointConverter().toJson(instance.venueLocation),
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };
