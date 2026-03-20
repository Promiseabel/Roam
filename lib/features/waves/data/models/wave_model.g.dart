// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wave_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WaveModel _$WaveModelFromJson(Map<String, dynamic> json) => _WaveModel(
      id: json['id'] as String,
      fromUserId: json['fromUserId'] as String,
      toUserId: json['toUserId'] as String,
      venueId: json['venueId'] as String,
      status: json['status'] as String,
      fromUserName: json['fromUserName'] as String,
      toUserName: json['toUserName'] as String,
      venueName: json['venueName'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      fromUserPhotoUrl: json['fromUserPhotoUrl'] as String?,
      toUserPhotoUrl: json['toUserPhotoUrl'] as String?,
      mutualAt: json['mutualAt'] == null
          ? null
          : DateTime.parse(json['mutualAt'] as String),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$WaveModelToJson(_WaveModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fromUserId': instance.fromUserId,
      'toUserId': instance.toUserId,
      'venueId': instance.venueId,
      'status': instance.status,
      'fromUserName': instance.fromUserName,
      'toUserName': instance.toUserName,
      'venueName': instance.venueName,
      'createdAt': instance.createdAt.toIso8601String(),
      'expiresAt': instance.expiresAt.toIso8601String(),
      'fromUserPhotoUrl': instance.fromUserPhotoUrl,
      'toUserPhotoUrl': instance.toUserPhotoUrl,
      'mutualAt': instance.mutualAt?.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };
