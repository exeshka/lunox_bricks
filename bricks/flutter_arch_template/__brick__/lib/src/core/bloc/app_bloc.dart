import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

abstract class AppBloc<Event, State> extends Bloc<Event, State> {
  AppBloc(super.initialState);

  final _subscriptions = <StreamSubscription<dynamic>>[];

  void listenUntilClosed<T>(Stream<T> stream, void Function(T event) onData) {
    _subscriptions.add(stream.listen(onData));
  }

  @override
  Future<void> close() async {
    await Future.wait(
      _subscriptions.map((subscription) => subscription.cancel()),
    );
    return super.close();
  }
}
