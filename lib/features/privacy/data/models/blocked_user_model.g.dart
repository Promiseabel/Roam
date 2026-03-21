// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'blocked_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BlockedUserModel _$BlockedUserModelFromJson(Map<String, dynamic> json) =>
    _BlockedUserModel(
      blockedUserId: json['blockedUserId'] as String,
      blockedAt: DateTime.parse(json['blockedAt'] as String),
      blockedUserName: json['blockedUserName'] as String?,
      blockedUserPhotoUrl: json['blockedUserPhotoUrl'] as String?,
    );

Map<String, dynamic> _$BlockedUserModelToJson(_BlockedUserModel instance) =>
    <String, dynamic>{
      'blockedUserId': instance.blockedUserId,
      'blockedAt': instance.blockedAt.toIso8601String(),
      'blockedUserName': instance.blockedUserName,
      'blockedUserPhotoUrl': instance.blockedUserPhotoUrl,
    };
