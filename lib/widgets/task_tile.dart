import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final ValueChanged<bool?>? onToggle;
  final VoidCallback? onEdit;

  const TaskTile({
    Key? key,
    required this.task,
    this.onToggle,
    this.onEdit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: task.isDone,
        onChanged: onToggle, // callback from HomeScreen
      ),
      title: Text(
        task.title,
        style: TextStyle(
          decoration: task.isDone ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: onEdit != null
          ? IconButton(
              onPressed: onEdit,
              icon: const Icon(Icons.edit),
            )
          : null,
    );
  }
}
