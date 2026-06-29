import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

final class FcmTokenInterceptorConfig {
  const FcmTokenInterceptorConfig({this.headerKey = 'fcm_token'});

  final String headerKey;
}

@lazySingleton
class FcmTokenInterceptor extends Interceptor {
  FcmTokenInterceptor(
    this._firebaseMessaging, [
    this._config = const FcmTokenInterceptorConfig(),
  ]);

  final FirebaseMessaging _firebaseMessaging;
  final FcmTokenInterceptorConfig _config;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _getToken();
    if (token != null && token.isNotEmpty) {
      options.headers[_config.headerKey] = token;
    }

    handler.next(options);
  }

  Future<String?> _getToken() async {
    try {
      if (await _shouldWaitForApnsToken() && !await _hasApnsToken()) {
        return null;
      }

      return await _firebaseMessaging.getToken();
    } catch (_) {
      return null;
    }
  }

  Future<bool> _shouldWaitForApnsToken() async {
    return !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.iOS ||
            defaultTargetPlatform == TargetPlatform.macOS);
  }

  Future<bool> _hasApnsToken() async {
    final apnsToken = await _getApnsToken();
    return apnsToken != null && apnsToken.isNotEmpty;
  }

  Future<String?> _getApnsToken() async {
    try {
      return await _firebaseMessaging.getAPNSToken();
    } catch (_) {
      return null;
    }
  }
}
