// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageModel _$MessageModelFromJson(Map<String, dynamic> json) =>
    _MessageModel(
      id: json['id'] as String,
      collabId: json['collabId'] as String,
      senderId: json['senderId'] as String,
      text: json['text'] as String,
      type: json['type'] as String,
      senderName: json['senderName'] as String,
      sentAt: DateTime.parse(json['sentAt'] as String),
      imageUrl: json['imageUrl'] as String?,
      senderPhotoUrl: json['senderPhotoUrl'] as String?,
      readAt: json['readAt'] == null
          ? null
          : DateTime.parse(json['readAt'] as String),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$MessageModelToJson(_MessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'collabId': instance.collabId,
      'senderId': instance.senderId,
      'text': instance.text,
      'type': instance.type,
      'senderName': instance.senderName,
      'sentAt': instance.sentAt.toIso8601String(),
      'imageUrl': instance.imageUrl,
      'senderPhotoUrl': instance.senderPhotoUrl,
      'readAt': instance.readAt?.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };
