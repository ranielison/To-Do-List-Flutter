import 'package:flutter_test/flutter_test.dart';
import 'package:to_do_flutter/app/domain/entities/tasks/task_entity.dart';
import 'package:to_do_flutter/app/domain/repositories/tasks_repository.dart';
import 'package:to_do_flutter/app/domain/usecases/save_tasks.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'save_tasks_test.mocks.dart';

@GenerateMocks([TasksRepository])
void main() {
  late MockTasksRepository mockRepository;
  late SaveTasks saveTasks;

  setUp(() {
    mockRepository = MockTasksRepository();
    saveTasks = SaveTasks(mockRepository);
  });

  group('SaveTasks', () {
    test('should save tasks successfully', () async {
      // arrange
      final tasks = [
        TaskEntity(id: '1', title: 'Task 1', isDone: false),
        TaskEntity(id: '2', title: 'Task 2', isDone: true),
        TaskEntity(id: '3', title: 'Task 3', isDone: false),
      ];

      when(mockRepository.saveTasks(tasks)).thenAnswer((_) async => {});

      // act
      await saveTasks(tasks);

      // assert
      verify(mockRepository.saveTasks(tasks)).called(1);
    });

    test('should throw an error if repository throws', () async {
      // arrange
      final tasks = [TaskEntity(id: '1', title: 'Task 1', isDone: false)];
      final exception = Exception('Repository error');

      when(mockRepository.saveTasks(tasks)).thenThrow(exception);

      // act & assert
      expect(() => saveTasks(tasks), throwsException);
      verify(mockRepository.saveTasks(tasks)).called(1);
    });
  });
}
