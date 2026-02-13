import 'dart:developer';

import 'package:task_app/core/data/sources/local/app_database.dart';
import 'package:task_app/feature/home/data/models/task_model.dart';

abstract interface class HomeLocal {
  Future<List<TaskModel>> getAllTasks();
}

class HomeLocalImpl implements HomeLocal {
  const HomeLocalImpl({required AppDatabase database}) : _db = database;

  final AppDatabase _db;

  @override
  Future<List<TaskModel>> getAllTasks() async {
    final data = await _db.select(_db.taskTable).get();

    return data.map((e) {
      final json = e.toJson();
      log("$json", name: "Json");
      return TaskModel.fromJson(json);
    }).toList();
  }
}
