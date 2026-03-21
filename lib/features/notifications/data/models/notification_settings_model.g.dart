// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationSettingsModel _$NotificationSettingsModelFromJson(
        Map<String, dynamic> json) =>
    _NotificationSettingsModel(
      masterToggle: json['masterToggle'] as bool? ?? true,
      waveReceived: json['waveReceived'] as bool? ?? true,
      waveMutual: json['waveMutual'] as bool? ?? true,
      collabProposed: json['collabProposed'] as bool? ?? true,
      collabConfirmed: json['collabConfirmed'] as bool? ?? true,
      collabReminder: json['collabReminder'] as bool? ?? true,
      messageReceived: json['messageReceived'] as bool? ?? true,
      eventStartingSoon: json['eventStartingSoon'] as bool? ?? true,
    );

Map<String, dynamic> _$NotificationSettingsModelToJson(
        _NotificationSettingsModel instance) =>
    <String, dynamic>{
      'masterToggle': instance.masterToggle,
      'waveReceived': instance.waveReceived,
      'waveMutual': instance.waveMutual,
      'collabProposed': instance.collabProposed,
      'collabConfirmed': instance.collabConfirmed,
      'collabReminder': instance.collabReminder,
      'messageReceived': instance.messageReceived,
      'eventStartingSoon': instance.eventStartingSoon,
    };
