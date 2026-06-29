import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';


part '{{feature_name.snakeCase()}}_api.g.dart';

@RestApi()
abstract class {{feature_name.pascalCase()}}Api {
  factory {{feature_name.pascalCase()}}Api(Dio dio, {String? baseUrl}) =
      _{{feature_name.pascalCase()}}Api;

  // @GET('/{{feature_name.paramCase()}}')
  // Future<List<{{feature_name.pascalCase()}}Item>> getItems();
}
