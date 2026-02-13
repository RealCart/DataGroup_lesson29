import 'package:task_app/core/domain/entity/task_entity.dart';

abstract interface class HomeRepository {
  Future<List<TaskEntity>> getAllTasks();
}
