import 'package:dio/dio.dart';

abstract interface class SimpleAuthTokenStorage {
  Future<String?> get token;

  Future<void> saveToken(String? token);

  Future<void> clear();
}

final class SimpleAuthInterceptorConfig {
  const SimpleAuthInterceptorConfig({
    this.authorizationHeader = 'Authorization',
    this.tokenPrefix = 'Bearer',
  });

  final String authorizationHeader;
  final String tokenPrefix;
}

class SimpleAuthInterceptor extends Interceptor {
  SimpleAuthInterceptor(
    this._tokenStorage, [
    this._config = const SimpleAuthInterceptorConfig(),
  ]);

  final SimpleAuthTokenStorage _tokenStorage;
  final SimpleAuthInterceptorConfig _config;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _tokenStorage.token;
    if (token != null && token.isNotEmpty) {
      options.headers[_config.authorizationHeader] =
          '${_config.tokenPrefix} $token';
    }

    handler.next(options);
  }
}
