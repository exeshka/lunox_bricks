import 'package:dio/dio.dart';

abstract interface class AuthTokenStorage {
  Future<String?> get accessToken;

  Future<String?> get refreshToken;

  Future<void> saveTokens(AuthTokens tokens);

  Future<void> clear();
}

abstract interface class AuthTokenRefresher {
  Future<AuthTokens> refresh(String refreshToken);
}

abstract interface class AuthSessionController {
  void restore();

  void expire();
}

final class AuthTokens {
  const AuthTokens({required this.accessToken, required this.refreshToken});

  final String? accessToken;
  final String? refreshToken;
}

final class AuthInterceptorConfig {
  const AuthInterceptorConfig({
    this.authorizationHeader = 'Authorization',
    this.tokenPrefix = 'Bearer',
    this.retriedExtraKey = 'auth_retried',
    this.refreshRequestPath = '/auth/refresh',
  });

  final String authorizationHeader;
  final String tokenPrefix;
  final String retriedExtraKey;
  final String refreshRequestPath;
}

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor(
    this._tokenStorage,
    this._tokenRefresher,
    this._authSessionController, [
    this._config = const AuthInterceptorConfig(),
  ]);

  final AuthTokenStorage _tokenStorage;
  final AuthTokenRefresher _tokenRefresher;
  final AuthSessionController _authSessionController;
  final AuthInterceptorConfig _config;

  Dio? _dio;
  Future<AuthTokens>? _refreshFuture;

  void attach(Dio dio) {
    _dio = dio;
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final accessToken = await _tokenStorage.accessToken;
    if (accessToken != null && accessToken.isNotEmpty) {
      options.headers[_config.authorizationHeader] =
          '${_config.tokenPrefix} $accessToken';
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final requestOptions = err.requestOptions;

    if (!_shouldRefresh(err, requestOptions)) {
      handler.next(err);
      return;
    }

    final dio = _dio;
    if (dio == null) {
      handler.next(err);
      return;
    }

    try {
      final tokens = await _refreshTokens();
      final accessToken = tokens.accessToken;

      if (accessToken == null || accessToken.isEmpty) {
        await _expireSession();
        handler.next(err);
        return;
      }

      final retryOptions = _copyRequestOptions(
        requestOptions,
        accessToken: accessToken,
      );

      final response = await dio.fetch<dynamic>(retryOptions);
      handler.resolve(response);
    } on DioException catch (refreshError) {
      await _expireSession();
      handler.next(refreshError);
    } catch (_) {
      await _expireSession();
      handler.next(err);
    }
  }

  bool _shouldRefresh(DioException err, RequestOptions requestOptions) {
    return err.response?.statusCode == 401 &&
        requestOptions.extra[_config.retriedExtraKey] != true;
  }

  Future<AuthTokens> _refreshTokens() {
    _refreshFuture ??= _performRefresh().whenComplete(() {
      _refreshFuture = null;
    });

    return _refreshFuture!;
  }

  Future<AuthTokens> _performRefresh() async {
    final refreshToken = await _tokenStorage.refreshToken;

    if (refreshToken == null || refreshToken.isEmpty) {
      throw DioException(
        requestOptions: RequestOptions(path: _config.refreshRequestPath),
        type: DioExceptionType.badResponse,
        response: Response<void>(
          requestOptions: RequestOptions(path: _config.refreshRequestPath),
          statusCode: 401,
        ),
      );
    }

    final tokens = await _tokenRefresher.refresh(refreshToken);
    await _tokenStorage.saveTokens(tokens);
    _authSessionController.restore();
    return tokens;
  }

  Future<void> _expireSession() async {
    await _tokenStorage.clear();
    _authSessionController.expire();
  }

  RequestOptions _copyRequestOptions(
    RequestOptions requestOptions, {
    required String accessToken,
  }) {
    final headers = Map<String, dynamic>.from(requestOptions.headers);
    headers[_config.authorizationHeader] =
        '${_config.tokenPrefix} $accessToken';

    final extra = Map<String, dynamic>.from(requestOptions.extra);
    extra[_config.retriedExtraKey] = true;

    return requestOptions.copyWith(headers: headers, extra: extra);
  }
}
