import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../domain/domain.dart';
import '../source/source.dart';

@LazySingleton(as: MenuCatalogRepository)
class MenuCatalogRepositoryImpl implements MenuCatalogRepository {
  const MenuCatalogRepositoryImpl(this._api);

  final MenuCatalogApi _api;

  @override
  Future<List<CatalogProduct>> getMenuCatalog() async {
    await Future.delayed(Durations.medium4);

    return [
      .new("1", "Mock product name", null, 5000),
      .new("1", "Mock product name", null, 5000),
      .new("1", "Mock product name", null, 5000),
      .new("1", "Mock product name", null, 5000),
      .new("1", "Mock product name", null, 5000),
    ];
  }
}
