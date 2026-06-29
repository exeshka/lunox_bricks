import 'package:archi_test/src/features/menu_catalog/menu_catalog.dart';

abstract interface class MenuCatalogRepository {
  Future<List<CatalogProduct>> getMenuCatalog();
}
