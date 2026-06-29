import 'package:archi_test/src/core/bloc/app_bloc.dart';
import 'package:archi_test/src/core/events/app_event_bus.dart';
import 'package:archi_test/src/core/events/app_events.dart';
import 'package:archi_test/src/features/menu_catalog/domain/domain.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'menu_catalog_event.dart';
part 'menu_catalog_state.dart';
part 'menu_catalog_bloc.freezed.dart';

@injectable
class MenuCatalogBloc extends AppBloc<MenuCatalogEvent, MenuCatalogState> {
  MenuCatalogBloc(this._eventBus, this._catalogRepository) : super(_Initial()) {
    on<MenuCatalogEvent>((event, emit) async {
      try {
        await event.map(
          started: (value) async {
            emit(.loading());

            final result = await _catalogRepository.getMenuCatalog();

            emit(.success(products: result));
          },
        );
      } catch (e) {
        emit(.error());
      }
    });

    listenUntilClosed(_eventBus.on<ServerHasNewMenuCatalog>(), (event) {
      add(.started());
    });
  }

  final AppEventBus _eventBus;
  final MenuCatalogRepository _catalogRepository;
}
