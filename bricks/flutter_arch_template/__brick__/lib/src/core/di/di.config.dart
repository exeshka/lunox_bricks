// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:firebase_messaging/firebase_messaging.dart' as _i892;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:talker_flutter/talker_flutter.dart' as _i207;

import '../api/interseptors/auth_interseptor.dart' as _i756;
import '../api/interseptors/fcm_token_interseptor.dart' as _i910;
import '../api/interseptors/locale_interseptor.dart' as _i969;
import '../api/interseptors/simple_auth_interseptor.dart' as _i533;
import '../api/storage/shared_preferences_auth_token_storage.dart' as _i1011;
import '../api/storage/shared_preferences_simple_auth_token_storage.dart'
    as _i897;
import '../config/app_config.dart' as _i650;
import '../events/app_event_bus.dart' as _i851;
import '../router/router.dart' as _i285;
import 'module/app_module.dart' as _i106;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.sharedPreferences(),
      preResolve: true,
    );
    gh.lazySingleton<_i969.LocaleInterceptor>(() => _i969.LocaleInterceptor());
    gh.lazySingleton<_i207.Talker>(() => appModule.talker());
    gh.lazySingleton<_i892.FirebaseMessaging>(
      () => appModule.firebaseMessaging(),
    );
    gh.lazySingleton<_i650.AppConfig>(() => appModule.appConfig());
    gh.lazySingleton<_i910.FcmTokenInterceptorConfig>(
      () => appModule.fcmTokenInterceptorConfig(),
    );
    gh.lazySingleton<_i285.AppRouter>(() => _i285.AppRouter());
    gh.lazySingleton<_i851.AppEventBus>(
      () => _i851.AppEventBus(gh<_i207.Talker>()),
    );
    gh.lazySingleton<_i910.FcmTokenInterceptor>(
      () => _i910.FcmTokenInterceptor(
        gh<_i892.FirebaseMessaging>(),
        gh<_i910.FcmTokenInterceptorConfig>(),
      ),
    );
    gh.lazySingleton<_i361.Dio>(() => appModule.dio(gh<_i650.AppConfig>()));
    gh.lazySingleton<_i756.AuthTokenStorage>(
      () => _i1011.SharedPreferencesAuthTokenStorage(
        gh<_i460.SharedPreferences>(),
      ),
    );
    gh.lazySingleton<_i533.SimpleAuthTokenStorage>(
      () => _i897.SharedPreferencesSimpleAuthTokenStorage(
        gh<_i460.SharedPreferences>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i106.AppModule {}
