import 'package:to_do_flutter/app/data/datasources/tasks_local_datasource.dart';
import 'package:to_do_flutter/app/data/models/task_model.dart';
import 'package:to_do_flutter/app/domain/entities/tasks/task_entity.dart';
import 'package:to_do_flutter/app/domain/repositories/tasks_repository.dart';

class TasksRepositoryImpl implements TasksRepository {
  final TasksLocalDatasource tasksLocalDatasource;

  const TasksRepositoryImpl(this.tasksLocalDatasource);

  @override
  List<TaskEntity> getTasks() {
    List<TaskModel> data = tasksLocalDatasource.getTasks();

    return data.map((item) => item.toEntity()).toList();
  }

  @override
  Future<void> saveTasks(List<TaskEntity> tasks) async {
    final parsedData = tasks
        .map(
          (item) => {'id': item.id, 'title': item.title, 'isDone': item.isDone},
        )
        .toList();
    await tasksLocalDatasource.saveTasks(parsedData);
  }
}
