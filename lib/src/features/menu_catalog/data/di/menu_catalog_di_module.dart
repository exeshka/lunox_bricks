import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../source/source.dart';

@module
abstract class MenuCatalogDiModule {
  @lazySingleton
  MenuCatalogApi menuCatalogApi(Dio dio) =>
      MenuCatalogApi(dio);
}
