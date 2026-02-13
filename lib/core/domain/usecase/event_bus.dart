import 'dart:async';

enum EventBusStatus {
  refresh,
}

class EventBus {
  EventBus._();

  factory EventBus() {
    instance ??= EventBus._();

    return instance!;
  }

  static EventBus? instance;

  final StreamController<EventBusStatus> _controller = StreamController();

  Stream<EventBusStatus> get stream => _controller.stream;

  void notifyListeners() {
    _controller.add(.refresh);
  }

  void dispose() {
    _controller.close();
    instance = null;
  }
}
