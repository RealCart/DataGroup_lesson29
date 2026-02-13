import 'package:task_app/feature/create/data/source/local/create_local.dart';
import 'package:task_app/feature/create/domain/entity/create_req_param_rentity.dart';
import 'package:task_app/feature/create/domain/repository/create_repository.dart';

class CreateRepositoryImpl implements CreateRepository {
  const CreateRepositoryImpl({required CreateLocal local}) : _local = local;

  final CreateLocal _local;

  @override
  Future<void> createTask(CreateReqParamEntity param) async {
    await _local.createTask(param);
  }
}
