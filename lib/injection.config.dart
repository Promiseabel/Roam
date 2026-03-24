// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:firebase_remote_config/firebase_remote_config.dart' as _i627;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import 'core/services/api_client.dart' as _i448;
import 'core/services/auth_service.dart' as _i630;
import 'core/services/call_service.dart' as _i784;
import 'core/services/firebase_service.dart' as _i891;
import 'core/services/location_service.dart' as _i65;
import 'core/services/notification_service.dart' as _i1011;
import 'core/services/notification_settings_provider.dart' as _i1060;
import 'core/services/permission_service.dart' as _i114;
import 'core/services/remote_config_service.dart' as _i910;
import 'core/services/storage_service.dart' as _i243;
import 'features/chat/data/repositories/chat_repository.dart' as _i488;
import 'features/chat/data/repositories/chat_repository_impl.dart' as _i382;
import 'features/chat/logic/chat_cubit.dart' as _i472;
import 'features/check_in/data/repositories/check_in_repository.dart' as _i22;
import 'features/check_in/data/repositories/check_in_repository_impl.dart'
    as _i294;
import 'features/check_in/logic/check_in_cubit.dart' as _i261;
import 'features/collabs/data/repositories/collab_repository.dart' as _i404;
import 'features/collabs/data/repositories/collab_repository_impl.dart'
    as _i829;
import 'features/collabs/logic/call_cubit.dart' as _i761;
import 'features/collabs/logic/collab_detail_cubit.dart' as _i634;
import 'features/collabs/logic/collab_propose_cubit.dart' as _i314;
import 'features/collabs/logic/collabs_list_cubit.dart' as _i10;
import 'features/discover/data/repositories/venue_repository.dart' as _i502;
import 'features/discover/data/repositories/venue_repository_impl.dart'
    as _i312;
import 'features/discover/logic/discover_bloc.dart' as _i1018;
import 'features/discover/logic/map_controller_cubit.dart' as _i403;
import 'features/events/data/repositories/event_repository.dart' as _i422;
import 'features/events/data/repositories/event_repository_impl.dart' as _i359;
import 'features/events/logic/event_create_cubit.dart' as _i481;
import 'features/notifications/logic/notification_settings_cubit.dart' as _i363;
import 'features/onboarding/data/repositories/auth_repository.dart' as _i874;
import 'features/onboarding/data/repositories/auth_repository_impl.dart'
    as _i100;
import 'features/onboarding/logic/auth_cubit.dart' as _i216;
import 'features/onboarding/logic/onboarding_cubit.dart' as _i325;
import 'features/privacy/data/repositories/block_repository.dart' as _i695;
import 'features/privacy/data/repositories/block_repository_impl.dart' as _i406;
import 'features/privacy/logic/blocked_users_cubit.dart' as _i93;
import 'features/privacy/logic/privacy_cubit.dart' as _i902;
import 'features/profile/data/repositories/profile_repository.dart' as _i363;
import 'features/profile/data/repositories/profile_repository_impl.dart'
    as _i277;
import 'features/profile/logic/edit_profile_cubit.dart' as _i1068;
import 'features/profile/logic/profile_cubit.dart' as _i626;
import 'features/venue/logic/venue_bloc.dart' as _i156;
import 'features/venue/logic/vibe_picker_cubit.dart' as _i73;
import 'features/waves/data/repositories/wave_repository.dart' as _i1009;
import 'features/waves/data/repositories/wave_repository_impl.dart' as _i680;
import 'features/waves/logic/wave_action_cubit.dart' as _i698;
import 'features/waves/logic/waves_bloc.dart' as _i936;
import 'shared/logic/collab_badge_cubit.dart' as _i1008;
import 'shared/logic/wave_badge_cubit.dart' as _i473;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i403.MapControllerCubit>(() => _i403.MapControllerCubit());
    gh.factory<_i363.NotificationSettingsCubit>(
        () => _i363.NotificationSettingsCubit());
    gh.lazySingleton<_i448.ApiClient>(() => _i448.ApiClient());
    gh.lazySingleton<_i784.CallService>(
      () => _i784.CallService(),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i891.FirebaseService>(() => _i891.FirebaseService());
    gh.lazySingleton<_i65.LocationService>(() => _i65.LocationService());
    gh.lazySingleton<_i114.PermissionService>(() => _i114.PermissionService());
    gh.lazySingleton<_i910.RemoteConfigService>(
        () => _i910.RemoteConfigService(gh<_i627.FirebaseRemoteConfig>()));
    gh.lazySingleton<_i1009.WaveRepository>(
        () => _i680.WaveRepositoryImpl(gh<_i891.FirebaseService>()));
    gh.lazySingleton<_i404.CollabRepository>(
        () => _i829.CollabRepositoryImpl(gh<_i891.FirebaseService>()));
    gh.lazySingleton<_i502.VenueRepository>(() => _i312.VenueRepositoryImpl(
          gh<_i891.FirebaseService>(),
          gh<_i448.ApiClient>(),
        ));
    gh.lazySingleton<_i488.ChatRepository>(
        () => _i382.ChatRepositoryImpl(gh<_i891.FirebaseService>()));
    gh.lazySingleton<_i22.CheckInRepository>(() => _i294.CheckInRepositoryImpl(
          gh<_i891.FirebaseService>(),
          gh<_i65.LocationService>(),
        ));
    gh.lazySingleton<_i630.AuthService>(
        () => _i630.AuthService(gh<_i891.FirebaseService>()));
    gh.lazySingleton<_i243.StorageService>(
        () => _i243.StorageService(gh<_i891.FirebaseService>()));
    gh.factory<_i472.ChatCubit>(() => _i472.ChatCubit(
          gh<_i488.ChatRepository>(),
          gh<_i404.CollabRepository>(),
        ));
    gh.lazySingleton<_i363.ProfileRepository>(
        () => _i277.ProfileRepositoryImpl(gh<_i891.FirebaseService>()));
    gh.factory<_i698.WaveActionCubit>(
        () => _i698.WaveActionCubit(gh<_i1009.WaveRepository>()));
    gh.factory<_i936.WavesBloc>(
        () => _i936.WavesBloc(gh<_i1009.WaveRepository>()));
    gh.factory<_i1018.DiscoverBloc>(() => _i1018.DiscoverBloc(
          gh<_i502.VenueRepository>(),
          gh<_i65.LocationService>(),
        ));
    gh.lazySingleton<_i874.AuthRepository>(() => _i100.AuthRepositoryImpl(
          gh<_i630.AuthService>(),
          gh<_i891.FirebaseService>(),
        ));
    gh.lazySingleton<_i422.EventRepository>(
        () => _i359.EventRepositoryImpl(gh<_i891.FirebaseService>()));
    gh.factory<_i761.CallCubit>(() => _i761.CallCubit(gh<_i784.CallService>()));
    gh.factory<_i73.VibePickerCubit>(
        () => _i73.VibePickerCubit(gh<_i22.CheckInRepository>()));
    gh.factory<_i261.CheckInCubit>(() => _i261.CheckInCubit(
          gh<_i22.CheckInRepository>(),
          gh<_i65.LocationService>(),
        ));
    gh.lazySingleton<_i1011.NotificationService>(
        () => _i1011.NotificationService(
              gh<_i891.FirebaseService>(),
              gh<_i630.AuthService>(),
              gh<_i1060.NotificationSettingsProvider>(),
            ));
    gh.factory<_i481.EventCreateCubit>(
        () => _i481.EventCreateCubit(gh<_i422.EventRepository>()));
    gh.factory<_i1068.EditProfileCubit>(
        () => _i1068.EditProfileCubit(gh<_i363.ProfileRepository>()));
    gh.factory<_i626.ProfileCubit>(
        () => _i626.ProfileCubit(gh<_i363.ProfileRepository>()));
    gh.factory<_i156.VenueBloc>(() => _i156.VenueBloc(
          gh<_i502.VenueRepository>(),
          gh<_i22.CheckInRepository>(),
        ));
    gh.lazySingleton<_i695.BlockRepository>(() => _i406.BlockRepositoryImpl(
          gh<_i891.FirebaseService>(),
          gh<_i630.AuthService>(),
        ));
    gh.factory<_i634.CollabDetailCubit>(
        () => _i634.CollabDetailCubit(gh<_i404.CollabRepository>()));
    gh.factory<_i314.CollabProposeCubit>(
        () => _i314.CollabProposeCubit(gh<_i404.CollabRepository>()));
    gh.factory<_i10.CollabsListCubit>(
        () => _i10.CollabsListCubit(gh<_i404.CollabRepository>()));
    gh.factory<_i1008.CollabBadgeCubit>(() => _i1008.CollabBadgeCubit(
          gh<_i891.FirebaseService>(),
          gh<_i630.AuthService>(),
        ));
    gh.factory<_i473.WaveBadgeCubit>(() => _i473.WaveBadgeCubit(
          gh<_i891.FirebaseService>(),
          gh<_i630.AuthService>(),
        ));
    gh.factory<_i902.PrivacyCubit>(
        () => _i902.PrivacyCubit(gh<_i874.AuthRepository>()));
    gh.lazySingleton<_i216.AuthCubit>(
        () => _i216.AuthCubit(gh<_i874.AuthRepository>()));
    gh.factory<_i93.BlockedUsersCubit>(
        () => _i93.BlockedUsersCubit(gh<_i695.BlockRepository>()));
    gh.lazySingleton<_i325.OnboardingCubit>(() => _i325.OnboardingCubit(
          gh<_i874.AuthRepository>(),
          gh<_i114.PermissionService>(),
          gh<_i243.StorageService>(),
          gh<_i216.AuthCubit>(),
        ));
    return this;
  }
}
