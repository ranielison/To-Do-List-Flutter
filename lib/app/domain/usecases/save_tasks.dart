import 'package:to_do_flutter/app/core/usecases/usecase.dart';
import 'package:to_do_flutter/app/domain/entities/tasks/task_entity.dart';
import 'package:to_do_flutter/app/domain/repositories/tasks_repository.dart';

class SaveTasks extends UseCase<void, List<TaskEntity>> {
  final TasksRepository _repo;

  SaveTasks(this._repo);

  @override
  Future<void> call(List<TaskEntity> params) => _repo.saveTasks(params);
}
