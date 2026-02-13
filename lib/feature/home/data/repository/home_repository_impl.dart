import 'package:task_app/feature/home/data/sources/local/home_local.dart';
import 'package:task_app/core/domain/entity/task_entity.dart';
import 'package:task_app/feature/home/domain/repository/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl({required HomeLocal local}) : _local = local;

  final HomeLocal _local;

  @override
  Future<List<TaskEntity>> getAllTasks() async {
    final response = await _local.getAllTasks();

    return (response.map((e) => e.toEntity()).toList());
  }
}
