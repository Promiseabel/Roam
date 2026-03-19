// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserModel _$UserModelFromJson(Map<String, dynamic> json) => _UserModel(
      uid: json['uid'] as String,
      firstName: json['firstName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      photoUrl: json['photoUrl'] as String?,
      bannerUrl: json['bannerUrl'] as String?,
      bio: json['bio'] as String?,
      vibes:
          (json['vibes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      privacyFilter: (json['privacyFilter'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      fcmToken: json['fcmToken'] as String?,
      isOnboarded: json['isOnboarded'] as bool? ?? false,
      activeCheckInId: json['activeCheckInId'] as String?,
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$UserModelToJson(_UserModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'firstName': instance.firstName,
      'phoneNumber': instance.phoneNumber,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'photoUrl': instance.photoUrl,
      'bannerUrl': instance.bannerUrl,
      'bio': instance.bio,
      'vibes': instance.vibes,
      'privacyFilter': instance.privacyFilter,
      'fcmToken': instance.fcmToken,
      'isOnboarded': instance.isOnboarded,
      'activeCheckInId': instance.activeCheckInId,
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };
