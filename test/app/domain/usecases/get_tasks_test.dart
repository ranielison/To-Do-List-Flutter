import 'package:flutter_test/flutter_test.dart';
import 'package:to_do_flutter/app/core/usecases/usecase.dart';
import 'package:to_do_flutter/app/domain/entities/tasks/task_entity.dart';
import 'package:to_do_flutter/app/domain/repositories/tasks_repository.dart';
import 'package:to_do_flutter/app/domain/usecases/get_tasks.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'get_tasks_test.mocks.dart';

@GenerateMocks([TasksRepository])
void main() {
  late MockTasksRepository mockRepository;
  late GetTasks getTasks;

  setUp(() {
    mockRepository = MockTasksRepository();
    getTasks = GetTasks(mockRepository);
  });

  group('GetTasks', () {
    test('should return a List of TaskEntity when repository returns data', () {
      // arrange
      final tasks = [
        TaskEntity(id: '1', title: 'Task 1', isDone: false),
        TaskEntity(id: '2', title: 'Task 2', isDone: true),
        TaskEntity(id: '3', title: 'Task 3', isDone: false),
      ];

      when(mockRepository.getTasks()).thenReturn(tasks);

      // act
      final result = getTasks(NoParams());

      // assert
      expect(result, isA<List<TaskEntity>>());
      expect(result.length, equals(3));

      expect(result, equals(tasks));
      verify(mockRepository.getTasks()).called(1);
    });

    test('should return an empty List when repository returns empty', () {
      // arrange
      when(mockRepository.getTasks()).thenReturn([]);

      // act
      final result = getTasks(NoParams());

      // assert
      expect(result, isA<List<TaskEntity>>());
      expect(result, isEmpty);
      verify(mockRepository.getTasks()).called(1);
    });

    test('should throw an error if repository throws', () {
      // arrange
      final exception = Exception('Repository error');
      when(mockRepository.getTasks()).thenThrow(exception);

      // act & assert
      expect(() => getTasks(NoParams()), throwsException);
      verify(mockRepository.getTasks()).called(1);
    });
  });
}
