import 'package:to_do_flutter/app/core/usecases/usecase.dart';
import 'package:to_do_flutter/app/domain/entities/tasks/task_entity.dart';
import 'package:to_do_flutter/app/domain/repositories/tasks_repository.dart';

class GetTasks extends UseCase<List<TaskEntity>, NoParams> {
  final TasksRepository _repo;

  GetTasks(this._repo);

  @override
  List<TaskEntity> call(_) => _repo.getTasks();
}
