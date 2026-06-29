import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../source/source.dart';

@module
abstract class {{feature_name.pascalCase()}}DiModule {
  @lazySingleton
  {{feature_name.pascalCase()}}Api {{feature_name.camelCase()}}Api(Dio dio) =>
      {{feature_name.pascalCase()}}Api(dio);
}
