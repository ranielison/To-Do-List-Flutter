import 'package:flutter/material.dart';
import 'package:to_do_flutter/app/core/theme/app_colors.dart';
import 'package:to_do_flutter/app/domain/entities/tasks/task_entity.dart';

class TaskItem extends StatelessWidget {
  final TaskEntity task;
  final Function(bool?) onChanged;
  final Function()? onDeleteItem;

  const TaskItem({
    super.key,
    required this.task,
    required this.onChanged,
    this.onDeleteItem,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Checkbox(
          value: task.isDone,
          onChanged: onChanged,
          activeColor: AppColors.secondaryColor,
        ),
        SizedBox(width: 8),
        Text(
          task.title,
          style: TextStyle(
            fontSize: 16,
            color: task.isDone
                ? AppColors.secondaryColor.withValues(alpha: .5)
                : AppColors.secondaryColor,
            decoration: task.isDone
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
        ),
        Spacer(),
        IconButton(
          onPressed: onDeleteItem,
          icon: Icon(Icons.delete, color: Colors.red),
        ),
      ],
    );
  }
}
