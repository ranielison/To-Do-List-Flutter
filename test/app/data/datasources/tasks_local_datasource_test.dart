import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:to_do_flutter/app/core/helpers/local_storage_helper.dart';
import 'package:to_do_flutter/app/core/logger/app_logger.dart';
import 'package:to_do_flutter/app/data/datasources/tasks_local_datasource.dart';
import 'package:to_do_flutter/app/data/models/task_model.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import '../../../fixtures/fixture_reader.dart';
import 'tasks_local_datasource_test.mocks.dart';

@GenerateMocks([LocalStorageHelper, AppLogger])
void main() {
  late TasksLocalDatasourceImpl dataSourceImpl;
  late MockLocalStorageHelper mockLocalStorage;
  late MockAppLogger mockLogger;

  setUp(() {
    mockLocalStorage = MockLocalStorageHelper();
    mockLogger = MockAppLogger();

    dataSourceImpl = TasksLocalDatasourceImpl(
      localStorage: mockLocalStorage,
      log: mockLogger,
    );
  });

  group('GetTasks', () {
    test('should return a List of TaskModel when data exists', () {
      // arrange
      final jsonString = fixture('get_tasks_response.json');
      final decode = json.decode(jsonString);
      final tasksResponse = (decode as List)
          .map((item) => TaskModel.fromJson(item))
          .toList();

      when(mockLocalStorage.getData('tasks')).thenReturn(jsonString);

      // act
      final result = dataSourceImpl.getTasks();

      // assert
      expect(result, isA<List<TaskModel>>());
      expect(result.length, equals(5));
      expect(result[0].id, equals(tasksResponse[0].id));
      expect(result[0].title, equals(tasksResponse[0].title));
      expect(result[0].isDone, equals(tasksResponse[0].isDone));
      verify(mockLocalStorage.getData('tasks')).called(1);
    });

    test('should return an empty List when no data exists', () {
      // arrange
      when(mockLocalStorage.getData('tasks')).thenReturn(null);

      // act
      final result = dataSourceImpl.getTasks();

      // assert
      expect(result, isA<List<TaskModel>>());
      expect(result, isEmpty);
      verify(mockLocalStorage.getData('tasks')).called(1);
    });

    test('should throw an error when JSON parsing fails', () {
      // arrange
      when(mockLocalStorage.getData('tasks')).thenReturn('invalid json');
      when(mockLogger.error(any, any)).thenReturn(null);

      // act & assert
      expect(() => dataSourceImpl.getTasks(), throwsException);
      verify(mockLocalStorage.getData('tasks')).called(1);
      verify(mockLogger.error('Erro ao obter dados [GetTasks]', any)).called(1);
    });
  });

  group('SaveTasks', () {
    test('should save tasks successfully', () async {
      // arrange
      final tasks = [
        {'id': '1', 'title': 'Task 1', 'isDone': true},
        {'id': '2', 'title': 'Task 2', 'isDone': false},
      ];
      final jsonString = jsonEncode(tasks);

      when(
        mockLocalStorage.setData('tasks', jsonString),
      ).thenAnswer((_) async => {});

      // act
      await dataSourceImpl.saveTasks(tasks);

      // assert
      verify(mockLocalStorage.setData('tasks', jsonString)).called(1);
    });

    test('should throw an error when save fails', () async {
      // arrange
      final tasks = [
        {'id': '1', 'title': 'Task 1', 'isDone': true},
      ];
      final jsonString = jsonEncode(tasks);
      final exception = Exception('Storage error');

      when(mockLocalStorage.setData('tasks', jsonString)).thenThrow(exception);
      when(mockLogger.error(any, any)).thenReturn(null);

      // act & assert
      expect(() => dataSourceImpl.saveTasks(tasks), throwsException);
      verify(mockLocalStorage.setData('tasks', jsonString)).called(1);
      verify(
        mockLogger.error('Erro ao salvar dados [SaveTasks]', any),
      ).called(1);
    });
  });
}
