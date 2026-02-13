import 'package:drift/drift.dart';
import 'package:task_app/core/data/sources/local/app_database.dart';
import 'package:task_app/feature/create/domain/entity/create_req_param_rentity.dart';

abstract interface class CreateLocal {
  Future<void> createTask(CreateReqParamEntity param);
}

class CreateLocalImpl implements CreateLocal {
  const CreateLocalImpl({
    required AppDatabase database,
  }) : _db = database;

  final AppDatabase _db;

  @override
  Future<void> createTask(CreateReqParamEntity param) async {
    await _db
        .into(_db.taskTable)
        .insert(
          TaskTableCompanion.insert(
            title: param.title,
            description: Value(param.description),
          ),
        );
  }
}
