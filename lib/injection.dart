import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/services/notification_settings_provider.dart';
import 'package:roam/features/notifications/logic/notification_settings_cubit.dart';
import 'package:roam/injection.config.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit(preferRelativeImports: true)
Future<void> configureDependencies() async {
  getIt
    // Firebase Remote Config instance — needed by RemoteConfigService.
    ..registerLazySingleton<FirebaseRemoteConfig>(
      () => FirebaseRemoteConfig.instance,
    )
    // NotificationSettingsProvider — needed by NotificationService.
    ..registerFactory<NotificationSettingsProvider>(
      NotificationSettingsCubit.new,
    )
    ..init();
}
