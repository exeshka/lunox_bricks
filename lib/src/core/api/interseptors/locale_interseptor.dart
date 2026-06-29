import 'package:archi_test/src/core/services/locale_service.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class LocaleInterceptor extends Interceptor {
  static const headerKey = 'locale';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[headerKey] = LocaleService.notifier.value.languageCode;

    handler.next(options);
  }
}
