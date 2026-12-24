import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/layout_constants.dart';
import '../../domain/entities/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final ValueChanged<bool?>? onToggle;
  final VoidCallback? onDelete;

  const TaskTile({
    super.key,
    required this.task,
    this.onToggle,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: LayoutConstants.paddingM,
        vertical: LayoutConstants.paddingXS,
      ),
      elevation: LayoutConstants.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(LayoutConstants.radiusM),
      ),
      color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: LayoutConstants.paddingM,
          vertical: LayoutConstants.paddingXS,
        ),
        leading: Checkbox(
          value: task.isCompleted,
          onChanged: onToggle,
          activeColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(LayoutConstants.radiusS),
          ),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            fontSize: 16,
            color: task.isCompleted
                ? (isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight)
                : (isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight),
            decoration:
                task.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          color: AppColors.error,
          onPressed: onDelete,
        ),
      ),
    );
  }
}
