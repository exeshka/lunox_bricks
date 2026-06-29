part of 'menu_catalog_bloc.dart';

@freezed
sealed class MenuCatalogEvent with _$MenuCatalogEvent {
  const factory MenuCatalogEvent.started() = _Started;
}
