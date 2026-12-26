import 'package:flutter/material.dart';
import '../../domain/entities/task.dart';
import 'task_tile.dart';

class AnimatedTaskList extends StatelessWidget {
  final List<Task> tasks;
  final ValueChanged<Task> onToggle;
  final ValueChanged<Task> onDelete;

  const AnimatedTaskList({
    super.key,
    required this.tasks,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return AnimatedSwitcher(
          key: ValueKey(task.id),
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return SizeTransition(
              sizeFactor: animation,
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          child: TaskTile(
            key: ValueKey('task_tile_${task.id}'),
            task: task,
            onToggle: (_) => onToggle(task),
            onDelete: () => onDelete(task),
          ),
        );
      },
    );
  }
}
