import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:task_app/core/domain/usecase/event_bus.dart';
import 'package:task_app/core/utils/statuses/statuses.dart';
import 'package:task_app/core/domain/entity/task_entity.dart';
import 'package:task_app/feature/home/domain/repository/home_repository.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository _repository;
  final EventBus _eventBus;

  HomeBloc({
    required HomeRepository repository,
    required EventBus eventBus,
  }) : _repository = repository,
       _eventBus = eventBus,
       super(const HomeState()) {
    on<GetTasksEvent>(_onGetTasks);

    _eventBus.stream.listen((e) {
      switch (e) {
        case .refresh:
          add(GetTasksEvent());
          break;
      }
    });
  }

  void _onGetTasks(GetTasksEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: .loading));
    final response = await _repository.getAllTasks();
    log("$response", name: "Tasks");
    emit(
      state.copyWith(
        status: .success,
        tasks: response,
      ),
    );
  }
}
