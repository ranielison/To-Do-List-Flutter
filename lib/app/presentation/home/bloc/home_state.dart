part of 'home_bloc.dart';

@immutable
sealed class HomeState extends Equatable {
  @override
  List<Object?> get props => [];
}

final class HomeInitial extends HomeState {}

final class HomeSuccess extends HomeState {
  final FilterType selectedFilter;
  final List<TaskEntity> tasks;
  final List<TaskEntity> filteredTasks;

  HomeSuccess({
    this.selectedFilter = FilterType.all,
    this.tasks = const [],
    this.filteredTasks = const [],
  });

  bool get isFiltered => filteredTasks.isNotEmpty;

  HomeSuccess copyWith({
    FilterType? selectedFilter,
    List<TaskEntity>? tasks,
    List<TaskEntity>? filteredTasks,
  }) {
    return HomeSuccess(
      selectedFilter: selectedFilter ?? this.selectedFilter,
      tasks: tasks ?? this.tasks,
      filteredTasks: filteredTasks ?? this.filteredTasks,
    );
  }

  @override
  List<Object?> get props => [selectedFilter, tasks, filteredTasks];
}
