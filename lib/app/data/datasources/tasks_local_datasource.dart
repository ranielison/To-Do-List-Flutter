import 'dart:convert';

import 'package:to_do_flutter/app/core/helpers/local_storage_helper.dart';
import 'package:to_do_flutter/app/core/logger/app_logger.dart';
import 'package:to_do_flutter/app/data/models/task_model.dart';

abstract class TasksLocalDatasource {
  List<TaskModel> getTasks();
  Future<void> saveTasks(List<Map<String, dynamic>> data);
}

class TasksLocalDatasourceImpl implements TasksLocalDatasource {
  final LocalStorageHelper localStorage;
  final AppLogger log;

  TasksLocalDatasourceImpl({required this.localStorage, required this.log});

  @override
  List<TaskModel> getTasks() {
    try {
      final data = localStorage.getData('tasks');
      if (data == null) return [];
      final parsedData = jsonDecode(data);
      return (parsedData as List)
          .map((item) => TaskModel.fromJson(item))
          .toList();
    } catch (e) {
      log.error('Erro ao obter dados [GetTasks]', e);
      rethrow;
    }
  }

  @override
  Future<void> saveTasks(List<Map<String, dynamic>> data) async {
    try {
      await localStorage.setData('tasks', jsonEncode(data));
    } catch (e) {
      log.error('Erro ao salvar dados [SaveTasks]', e);
      rethrow;
    }
  }
}
