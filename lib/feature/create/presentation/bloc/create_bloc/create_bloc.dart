import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:task_app/core/domain/usecase/event_bus.dart';
import 'package:task_app/core/utils/statuses/statuses.dart';
import 'package:task_app/feature/create/domain/entity/create_req_param_rentity.dart';
import 'package:task_app/feature/create/domain/repository/create_repository.dart';

part 'create_event.dart';
part 'create_state.dart';

class CreateBloc extends Bloc<CreateEvent, CreateState> {
  final CreateRepository _repository;
  final EventBus _eventBus;

  CreateBloc({
    required EventBus eventBus,
    required CreateRepository repository,
  }) : _repository = repository,
       _eventBus = eventBus,
       super(const CreateState()) {
    on<CreateTaskEvent>(_onCreateTask);
  }

  void _onCreateTask(CreateTaskEvent event, Emitter<CreateState> emit) async {
    log("New event");
    emit(state.copyWith(status: .loading));
    final CreateReqParamEntity param = (
      title: event.title.trim(),
      description: event.description?.trim(),
    );

    await _repository.createTask(param);
    await Future.delayed(Duration(seconds: 2));
    emit(state.copyWith(status: .success));
    log("${state.status}", name: "State");
    _eventBus.notifyListeners();
  }

  @override
  Future<void> close() {
    _eventBus.dispose();
    return super.close();
  }
}
