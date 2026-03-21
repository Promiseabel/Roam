// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatSession _$ChatSessionFromJson(Map<String, dynamic> json) => _ChatSession(
      collabId: json['collabId'] as String,
      partnerName: json['partnerName'] as String,
      collabStatus: json['collabStatus'] as String,
      collabWhere: json['collabWhere'] as String,
      collabWhen: json['collabWhen'] as String,
      partnerPhotoUrl: json['partnerPhotoUrl'] as String?,
      collabOrigin: json['collabOrigin'] as String?,
      expiresAt: json['expiresAt'] == null
          ? null
          : DateTime.parse(json['expiresAt'] as String),
    );

Map<String, dynamic> _$ChatSessionToJson(_ChatSession instance) =>
    <String, dynamic>{
      'collabId': instance.collabId,
      'partnerName': instance.partnerName,
      'collabStatus': instance.collabStatus,
      'collabWhere': instance.collabWhere,
      'collabWhen': instance.collabWhen,
      'partnerPhotoUrl': instance.partnerPhotoUrl,
      'collabOrigin': instance.collabOrigin,
      'expiresAt': instance.expiresAt?.toIso8601String(),
    };
