import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:roam/features/notifications/data/models/notification_settings_model.dart';

part 'notification_settings_state.freezed.dart';

/// States for notification settings.
@freezed
sealed class NotificationSettingsState with _$NotificationSettingsState {
  const factory NotificationSettingsState.initial() = _Initial;
  const factory NotificationSettingsState.loading() = _Loading;
  const factory NotificationSettingsState.loaded({
    required NotificationSettingsModel settings,
  }) = _Loaded;
  const factory NotificationSettingsState.error(String message) = _Error;
}
