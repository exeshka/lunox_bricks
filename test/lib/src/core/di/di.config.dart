// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:archi_test/src/core/api/interseptors/auth_interseptor.dart'
    as _i116;
import 'package:archi_test/src/core/api/interseptors/fcm_token_interseptor.dart'
    as _i745;
import 'package:archi_test/src/core/api/interseptors/locale_interseptor.dart'
    as _i612;
import 'package:archi_test/src/core/api/interseptors/simple_auth_interseptor.dart'
    as _i505;
import 'package:archi_test/src/core/api/storage/shared_preferences_auth_token_storage.dart'
    as _i593;
import 'package:archi_test/src/core/api/storage/shared_preferences_simple_auth_token_storage.dart'
    as _i228;
import 'package:archi_test/src/core/config/app_config.dart' as _i680;
import 'package:archi_test/src/core/di/module/app_module.dart' as _i230;
import 'package:archi_test/src/core/events/app_event_bus.dart' as _i532;
import 'package:archi_test/src/core/router/router.dart' as _i175;
import 'package:archi_test/src/features/menu_catalog/data/di/menu_catalog_di_module.dart'
    as _i588;
import 'package:archi_test/src/features/menu_catalog/data/repositories/menu_catalog_repository_impl.dart'
    as _i140;
import 'package:archi_test/src/features/menu_catalog/data/source/source.dart'
    as _i633;
import 'package:archi_test/src/features/menu_catalog/domain/domain.dart'
    as _i238;
import 'package:archi_test/src/features/menu_catalog/presentation/blocs/menu_catalog/menu_catalog_bloc.dart'
    as _i385;
import 'package:dio/dio.dart' as _i361;
import 'package:firebase_messaging/firebase_messaging.dart' as _i892;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:talker_flutter/talker_flutter.dart' as _i207;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    final menuCatalogDiModule = _$MenuCatalogDiModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.sharedPreferences(),
      preResolve: true,
    );
    gh.lazySingleton<_i612.LocaleInterceptor>(() => _i612.LocaleInterceptor());
    gh.lazySingleton<_i207.Talker>(() => appModule.talker());
    gh.lazySingleton<_i892.FirebaseMessaging>(
      () => appModule.firebaseMessaging(),
    );
    gh.lazySingleton<_i680.AppConfig>(() => appModule.appConfig());
    gh.lazySingleton<_i745.FcmTokenInterceptorConfig>(
      () => appModule.fcmTokenInterceptorConfig(),
    );
    gh.lazySingleton<_i175.AppRouter>(() => _i175.AppRouter());
    gh.lazySingleton<_i532.AppEventBus>(
      () => _i532.AppEventBus(gh<_i207.Talker>()),
    );
    gh.lazySingleton<_i745.FcmTokenInterceptor>(
      () => _i745.FcmTokenInterceptor(
        gh<_i892.FirebaseMessaging>(),
        gh<_i745.FcmTokenInterceptorConfig>(),
      ),
    );
    gh.lazySingleton<_i361.Dio>(() => appModule.dio(gh<_i680.AppConfig>()));
    gh.lazySingleton<_i116.AuthTokenStorage>(
      () => _i593.SharedPreferencesAuthTokenStorage(
        gh<_i460.SharedPreferences>(),
      ),
    );
    gh.lazySingleton<_i505.SimpleAuthTokenStorage>(
      () => _i228.SharedPreferencesSimpleAuthTokenStorage(
        gh<_i460.SharedPreferences>(),
      ),
    );
    gh.lazySingleton<_i633.MenuCatalogApi>(
      () => menuCatalogDiModule.menuCatalogApi(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i238.MenuCatalogRepository>(
      () => _i140.MenuCatalogRepositoryImpl(gh<_i633.MenuCatalogApi>()),
    );
    gh.factory<_i385.MenuCatalogBloc>(
      () => _i385.MenuCatalogBloc(
        gh<_i532.AppEventBus>(),
        gh<_i238.MenuCatalogRepository>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i230.AppModule {}

class _$MenuCatalogDiModule extends _i588.MenuCatalogDiModule {}
