import 'package:task_app/feature/create/domain/entity/create_req_param_rentity.dart';

abstract interface class CreateRepository {
  Future<void> createTask(CreateReqParamEntity param);
}
