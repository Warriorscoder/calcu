import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/layout_constants.dart';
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
          child: Dismissible(
            key: ValueKey('dismissible_${task.id}'),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: LayoutConstants.paddingL),
              margin: const EdgeInsets.symmetric(
                horizontal: LayoutConstants.paddingM,
                vertical: LayoutConstants.paddingXS,
              ),
              decoration: BoxDecoration(
                color: AppColors.error,
                borderRadius: BorderRadius.circular(LayoutConstants.radiusM),
              ),
              child: const Icon(
                Icons.delete,
                color: Colors.white,
              ),
            ),
            confirmDismiss: (direction) async {
              onDelete(task);
              return false;
            },
            child: TaskTile(
              key: ValueKey('task_tile_${task.id}'),
              task: task,
              onToggle: (_) => onToggle(task),
              onDelete: () => onDelete(task),
            ),
          ),
        );
      },
    );
  }
}
