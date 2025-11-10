import 'package:to_do_flutter/app/domain/entities/tasks/task_entity.dart';

class TaskModel {
  final String id;
  final String title;
  final bool isDone;

  TaskModel({required this.id, required this.title, required this.isDone});

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      title: json['title'],
      isDone: json['isDone'],
    );
  }

  Map<String, dynamic> toJson(TaskModel taskModel) {
    return {'id': id, 'title': title, 'isDone': isDone};
  }

  TaskEntity toEntity() {
    return TaskEntity(id: id, title: title, isDone: isDone);
  }
}
