import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';


part 'menu_catalog_api.g.dart';

@RestApi()
abstract class MenuCatalogApi {
  factory MenuCatalogApi(Dio dio, {String? baseUrl}) =
      _MenuCatalogApi;

  // @GET('/menu-catalog')
  // Future<List<MenuCatalogItem>> getItems();
}
