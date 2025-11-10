part of 'home_bloc.dart';

@immutable
sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

final class SaveTasksEvent extends HomeEvent {
  final List<TaskEntity> tasks;

  const SaveTasksEvent({required this.tasks});

  @override
  List<Object?> get props => [tasks];
}

final class GetTasksEvent extends HomeEvent {}

final class OnFilterTasksEvent extends HomeEvent {
  final FilterType filter;

  const OnFilterTasksEvent({required this.filter});

  @override
  List<Object?> get props => [filter];
}

final class ToggleTaskEvent extends HomeEvent {
  final String taskId;

  const ToggleTaskEvent(this.taskId);

  @override
  List<Object?> get props => [taskId];
}

final class AddNewTaskEvent extends HomeEvent {
  final String title;

  const AddNewTaskEvent({required this.title});

  @override
  List<Object?> get props => [title];
}

final class DeleteTaskEvent extends HomeEvent {
  final String taskId;

  const DeleteTaskEvent(this.taskId);

  @override
  List<Object?> get props => [taskId];
}
