import 'package:archi_test/src/core/config/app_config.dart';
import 'package:archi_test/src/core/api/interseptors/fcm_token_interseptor.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talker_flutter/talker_flutter.dart';

@module
abstract class AppModule {
  @lazySingleton
  Talker talker() => TalkerFlutter.init();

  @lazySingleton
  FirebaseMessaging firebaseMessaging() => FirebaseMessaging.instance;

  @lazySingleton
  AppConfig appConfig() => AppConfig.current;

  @lazySingleton
  FcmTokenInterceptorConfig fcmTokenInterceptorConfig() =>
      const FcmTokenInterceptorConfig();

  @preResolve
  Future<SharedPreferences> sharedPreferences() =>
      SharedPreferences.getInstance();

  @lazySingleton
  Dio dio(AppConfig config) {
    return Dio(BaseOptions(baseUrl: config.apiBaseUrl));
  }
}
