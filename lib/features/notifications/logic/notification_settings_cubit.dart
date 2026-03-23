import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/services/notification_settings_provider.dart';
import 'package:roam/core/utils/app_logger.dart';
import 'package:roam/features/notifications/data/models/notification_settings_model.dart';
import 'package:roam/features/notifications/logic/notification_settings_state.dart';

/// Manages notification preference toggles with local persistence.
///
/// Implements [NotificationSettingsProvider] so core services can check
/// notification preferences without depending on the feature layer.
@injectable
class NotificationSettingsCubit
    extends HydratedCubit<NotificationSettingsState>
    implements NotificationSettingsProvider {
  NotificationSettingsCubit()
      : super(const NotificationSettingsState.initial());

  static const String _tag = 'NotificationSettingsCubit';

  /// Loads settings from hydrated storage or creates all-true defaults.
  void load() {
    // If already loaded from hydrated storage, keep current state.
    final loaded = state.mapOrNull(loaded: (s) => s);
    if (loaded != null) return;

    AppLogger.info('Loading notification settings with defaults', tag: _tag);
    emit(
      const NotificationSettingsState.loaded(
        settings: NotificationSettingsModel(),
      ),
    );
  }

  /// Toggles the master notification switch.
  ///
  /// When turned off, sub-toggle values are preserved but push is muted.
  /// When turned back on, previous sub-toggle values are restored.
  void toggleMaster() {
    final settings = _currentSettings;
    if (settings == null) return;

    emit(
      NotificationSettingsState.loaded(
        settings: settings.copyWith(masterToggle: !settings.masterToggle),
      ),
    );
    AppLogger.info(
      'Master toggle set to ${!settings.masterToggle}',
      tag: _tag,
    );
  }

  /// Toggles an individual notification setting by [key] name.
  void toggleSetting(String key) {
    final settings = _currentSettings;
    if (settings == null) return;

    final updated = switch (key) {
      'waveReceived' =>
        settings.copyWith(waveReceived: !settings.waveReceived),
      'waveMutual' => settings.copyWith(waveMutual: !settings.waveMutual),
      'collabProposed' =>
        settings.copyWith(collabProposed: !settings.collabProposed),
      'collabConfirmed' =>
        settings.copyWith(collabConfirmed: !settings.collabConfirmed),
      'collabReminder' =>
        settings.copyWith(collabReminder: !settings.collabReminder),
      'messageReceived' =>
        settings.copyWith(messageReceived: !settings.messageReceived),
      'eventStartingSoon' =>
        settings.copyWith(eventStartingSoon: !settings.eventStartingSoon),
      _ => settings,
    };

    if (updated != settings) {
      emit(NotificationSettingsState.loaded(settings: updated));
      AppLogger.info('Toggled $key', tag: _tag);
    }
  }

  /// Extracts the current [NotificationSettingsModel] if in loaded state.
  NotificationSettingsModel? get _currentSettings =>
      state.mapOrNull(loaded: (s) => s.settings);

  @override
  bool isTypeEnabled(String? type) {
    final settings = _currentSettings;
    if (settings == null) return true;
    if (!settings.masterToggle) return false;

    return switch (type) {
      'wave_received' => settings.waveReceived,
      'wave_mutual' => settings.waveMutual,
      'collab_proposed' => settings.collabProposed,
      'collab_confirmed' => settings.collabConfirmed,
      'collab_reminder' => settings.collabReminder,
      'message_received' => settings.messageReceived,
      'event_nearby' => settings.eventStartingSoon,
      'event_starting_soon' => settings.eventStartingSoon,
      _ => true,
    };
  }

  // ── HydratedCubit serialization ──────────────────────────────────────────

  @override
  NotificationSettingsState? fromJson(Map<String, dynamic> json) {
    try {
      final type = json['type'] as String?;
      if (type == 'loaded' && json['settings'] != null) {
        final settings = NotificationSettingsModel.fromJson(
          json['settings'] as Map<String, dynamic>,
        );
        return NotificationSettingsState.loaded(settings: settings);
      }
    } on Exception catch (e) {
      AppLogger.error(
        'NotificationSettingsCubit.fromJson failed: $e',
        tag: _tag,
        error: e,
      );
    }
    return null;
  }

  @override
  Map<String, dynamic>? toJson(NotificationSettingsState state) {
    return state.maybeWhen(
      loaded: (settings) => {
        'type': 'loaded',
        'settings': settings.toJson(),
      },
      orElse: () => null,
    );
  }
}
