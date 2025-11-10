import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:to_do_flutter/app/core/enums/filter_type.dart';
import 'package:to_do_flutter/app/core/logger/app_logger.dart';
import 'package:to_do_flutter/app/core/usecases/usecase.dart';
import 'package:to_do_flutter/app/domain/entities/tasks/task_entity.dart';
import 'package:to_do_flutter/app/domain/usecases/get_tasks.dart';
import 'package:to_do_flutter/app/domain/usecases/save_tasks.dart';
import 'package:uuid/uuid.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetTasks getTasks;
  final SaveTasks saveTasks;
  final AppLogger log;

  HomeBloc({required this.getTasks, required this.saveTasks, required this.log})
    : super(HomeInitial()) {
    on<GetTasksEvent>((event, emit) {
      final tasks = getTasks(NoParams());

      emit(HomeSuccess(tasks: tasks));
    });

    on<AddNewTaskEvent>((event, emit) async {
      final allTasks = List<TaskEntity>.from((state as HomeSuccess).tasks);

      final newTask = TaskEntity(
        id: Uuid().v4(),
        title: event.title,
        isDone: false,
      );

      allTasks.add(newTask);

      await saveTasks(allTasks);

      emit((state as HomeSuccess).copyWith(tasks: allTasks));

      await Future.delayed(const Duration(milliseconds: 400));

      add(OnFilterTasksEvent(filter: FilterType.all));
    });

    on<ToggleTaskEvent>((event, emit) async {
      final allTasks = List<TaskEntity>.from((state as HomeSuccess).tasks);

      final taskIndex = allTasks.indexWhere((item) => item.id == event.taskId);

      if (taskIndex < 0) {
        throw Exception('Task not found');
      }

      final updatedTask = TaskEntity(
        id: allTasks[taskIndex].id,
        title: allTasks[taskIndex].title,
        isDone: !allTasks[taskIndex].isDone,
      );

      allTasks[taskIndex] = updatedTask;

      await saveTasks(allTasks);

      emit((state as HomeSuccess).copyWith(tasks: allTasks));

      await Future.delayed(const Duration(milliseconds: 400));

      add(OnFilterTasksEvent(filter: FilterType.all));
    });

    on<DeleteTaskEvent>((event, emit) async {
      final allTasks = List<TaskEntity>.from((state as HomeSuccess).tasks);
      allTasks.removeWhere((item) => item.id == event.taskId);

      await saveTasks(allTasks);

      emit((state as HomeSuccess).copyWith(tasks: allTasks));
    });

    on<OnFilterTasksEvent>((event, emit) async {
      final allTasks = List<TaskEntity>.from((state as HomeSuccess).tasks);
      List<TaskEntity> filteredTasks;

      if (event.filter == FilterType.pending) {
        filteredTasks = allTasks.where((item) => !item.isDone).toList();
      } else if (event.filter == FilterType.done) {
        filteredTasks = allTasks.where((item) => item.isDone).toList();
      } else {
        filteredTasks = [];
      }

      emit(
        (state as HomeSuccess).copyWith(
          selectedFilter: event.filter,
          filteredTasks: filteredTasks,
        ),
      );
    });
  }
}
