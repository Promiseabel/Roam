import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/services/notification_settings_provider.dart';
import 'package:roam/features/notifications/logic/notification_settings_cubit.dart';
import 'package:roam/injection.config.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit(preferRelativeImports: true)
Future<void> configureDependencies() async {
  // Register NotificationSettingsProvider before init() so that
  // NotificationService (which depends on it) can be resolved.
  getIt
    ..registerFactory<NotificationSettingsProvider>(
      NotificationSettingsCubit.new,
    )
    ..init();
}
