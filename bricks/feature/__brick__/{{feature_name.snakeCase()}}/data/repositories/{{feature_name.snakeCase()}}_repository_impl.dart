import 'package:injectable/injectable.dart';

import '../../domain/domain.dart';
import '../source/source.dart';

@LazySingleton(as: {{feature_name.pascalCase()}}Repository)
class {{feature_name.pascalCase()}}RepositoryImpl
    implements {{feature_name.pascalCase()}}Repository {
  const {{feature_name.pascalCase()}}RepositoryImpl(this._api);

  final {{feature_name.pascalCase()}}Api _api;

 
}
