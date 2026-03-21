// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collab_proposal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CollabProposal _$CollabProposalFromJson(Map<String, dynamic> json) =>
    _CollabProposal(
      toUserId: json['toUserId'] as String,
      waveId: json['waveId'] as String,
      where: json['where'] as String,
      when: json['when'] as String,
      format: json['format'] as String,
      note: json['note'] as String?,
      parentCollabId: json['parentCollabId'] as String?,
    );

Map<String, dynamic> _$CollabProposalToJson(_CollabProposal instance) =>
    <String, dynamic>{
      'toUserId': instance.toUserId,
      'waveId': instance.waveId,
      'where': instance.where,
      'when': instance.when,
      'format': instance.format,
      'note': instance.note,
      'parentCollabId': instance.parentCollabId,
    };
