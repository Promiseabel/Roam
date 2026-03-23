/// Abstract provider for checking notification preferences.
///
/// Lives in `core/` so that `NotificationService` can depend on it without
/// importing from `features/`. The concrete implementation is
/// `NotificationSettingsCubit` in the notifications feature.
// ignore: one_member_abstracts
abstract class NotificationSettingsProvider {
  /// Whether notifications of the given [type] are currently enabled.
  ///
  /// Returns `true` by default if settings are unavailable.
  bool isTypeEnabled(String? type);
}
