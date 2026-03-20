// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'check_in_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CheckInModel _$CheckInModelFromJson(Map<String, dynamic> json) =>
    _CheckInModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      venueId: json['venueId'] as String,
      vibe: json['vibe'] as String,
      status: json['status'] as String,
      venueName: json['venueName'] as String,
      userName: json['userName'] as String,
      checkedInAt: DateTime.parse(json['checkedInAt'] as String),
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      eventId: json['eventId'] as String?,
      userPhotoUrl: json['userPhotoUrl'] as String?,
      checkedOutAt: json['checkedOutAt'] == null
          ? null
          : DateTime.parse(json['checkedOutAt'] as String),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$CheckInModelToJson(_CheckInModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'venueId': instance.venueId,
      'vibe': instance.vibe,
      'status': instance.status,
      'venueName': instance.venueName,
      'userName': instance.userName,
      'checkedInAt': instance.checkedInAt.toIso8601String(),
      'expiresAt': instance.expiresAt.toIso8601String(),
      'eventId': instance.eventId,
      'userPhotoUrl': instance.userPhotoUrl,
      'checkedOutAt': instance.checkedOutAt?.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };
