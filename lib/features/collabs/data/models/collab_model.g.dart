// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collab_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CollabModel _$CollabModelFromJson(Map<String, dynamic> json) => _CollabModel(
      id: json['id'] as String,
      userIds:
          (json['userIds'] as List<dynamic>).map((e) => e as String).toList(),
      proposerId: json['proposerId'] as String,
      waveId: json['waveId'] as String,
      where: json['where'] as String,
      when: json['when'] as String,
      format: json['format'] as String,
      status: json['status'] as String,
      proposerName: json['proposerName'] as String,
      recipientName: json['recipientName'] as String,
      chatId: json['chatId'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      note: json['note'] as String?,
      proposerPhotoUrl: json['proposerPhotoUrl'] as String?,
      recipientPhotoUrl: json['recipientPhotoUrl'] as String?,
      origin: json['origin'] as String? ?? 'planned',
      parentCollabId: json['parentCollabId'] as String?,
      lastMessageText: json['lastMessageText'] as String?,
      lastMessageAt: json['lastMessageAt'] == null
          ? null
          : DateTime.parse(json['lastMessageAt'] as String),
      confirmedAt: json['confirmedAt'] == null
          ? null
          : DateTime.parse(json['confirmedAt'] as String),
      inactiveAt: json['inactiveAt'] == null
          ? null
          : DateTime.parse(json['inactiveAt'] as String),
      expiresAt: json['expiresAt'] == null
          ? null
          : DateTime.parse(json['expiresAt'] as String),
      deletedAt: json['deletedAt'] == null
          ? null
          : DateTime.parse(json['deletedAt'] as String),
    );

Map<String, dynamic> _$CollabModelToJson(_CollabModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userIds': instance.userIds,
      'proposerId': instance.proposerId,
      'waveId': instance.waveId,
      'where': instance.where,
      'when': instance.when,
      'format': instance.format,
      'status': instance.status,
      'proposerName': instance.proposerName,
      'recipientName': instance.recipientName,
      'chatId': instance.chatId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'note': instance.note,
      'proposerPhotoUrl': instance.proposerPhotoUrl,
      'recipientPhotoUrl': instance.recipientPhotoUrl,
      'origin': instance.origin,
      'parentCollabId': instance.parentCollabId,
      'lastMessageText': instance.lastMessageText,
      'lastMessageAt': instance.lastMessageAt?.toIso8601String(),
      'confirmedAt': instance.confirmedAt?.toIso8601String(),
      'inactiveAt': instance.inactiveAt?.toIso8601String(),
      'expiresAt': instance.expiresAt?.toIso8601String(),
      'deletedAt': instance.deletedAt?.toIso8601String(),
    };
