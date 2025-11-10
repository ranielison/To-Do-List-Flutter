import 'package:to_do_flutter/app/domain/entities/tasks/task_entity.dart';

abstract class TasksRepository {
  List<TaskEntity> getTasks();
  Future<void> saveTasks(List<TaskEntity> tasks);
}
