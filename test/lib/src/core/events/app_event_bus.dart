import 'package:event_bus/event_bus.dart';
import 'package:injectable/injectable.dart';
import 'package:talker_flutter/talker_flutter.dart';

@lazySingleton
class AppEventBus {
  AppEventBus(this._talker) : _bus = EventBus();

  final EventBus _bus;
  final Talker _talker;

  Stream<T> on<T>() {
    _talker.debug('EventBus subscribe: $T');
    return _bus.on<T>();
  }

  void fire(Object event) {
    _talker.debug('EventBus fire: ${event.runtimeType} $event');
    _bus.fire(event);
  }
}
