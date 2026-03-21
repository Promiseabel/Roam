import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_settings_model.freezed.dart';
part 'notification_settings_model.g.dart';

/// Local notification preferences — persisted via HydratedCubit.
@freezed
abstract class NotificationSettingsModel with _$NotificationSettingsModel {
  const factory NotificationSettingsModel({
    @Default(true) bool masterToggle,
    @Default(true) bool waveReceived,
    @Default(true) bool waveMutual,
    @Default(true) bool collabProposed,
    @Default(true) bool collabConfirmed,
    @Default(true) bool collabReminder,
    @Default(true) bool messageReceived,
    @Default(true) bool eventStartingSoon,
  }) = _NotificationSettingsModel;

  factory NotificationSettingsModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationSettingsModelFromJson(json);
}
