part of 'menu_catalog_bloc.dart';

@freezed
sealed class MenuCatalogState with _$MenuCatalogState {
  const factory MenuCatalogState.initial() = _Initial;
  const factory MenuCatalogState.success({
    required List<CatalogProduct> products,
  }) = _Success;
  const factory MenuCatalogState.loading() = _Loading;

  const factory MenuCatalogState.error() = _error;
}
