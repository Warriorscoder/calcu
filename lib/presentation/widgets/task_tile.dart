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

    final textColor = task.isCompleted
        ? (isDark
            ? AppColors.textSecondaryDark
            : AppColors.textSecondaryLight)
        : (isDark
            ? AppColors.textPrimaryDark
            : AppColors.textPrimaryLight);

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
        leading: AnimatedScale(
          scale: task.isCompleted ? 1.15 : 1.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          child: Checkbox(
            value: task.isCompleted,
            onChanged: onToggle,
            activeColor: AppColors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(LayoutConstants.radiusS),
            ),
          ),
        ),
        title: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          style: TextStyle(
            fontSize: 16,
            color: textColor,
            decoration:
                task.isCompleted ? TextDecoration.lineThrough : TextDecoration.none,
            decorationColor: textColor,
          ),
          child: Text(task.title),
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
