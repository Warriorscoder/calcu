import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/layout_constants.dart';

class ClearCompletedActionBar extends StatelessWidget {
  final VoidCallback onClearCompleted;
  final int completedCount;

  const ClearCompletedActionBar({
    super.key,
    required this.onClearCompleted,
    this.completedCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    if (completedCount == 0) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: LayoutConstants.paddingM,
        vertical: LayoutConstants.paddingXS,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: LayoutConstants.paddingM,
          vertical: LayoutConstants.paddingS,
        ),
        decoration: BoxDecoration(
          color: (isDark ? AppColors.surfaceDark : AppColors.surfaceLight),
          borderRadius: BorderRadius.circular(LayoutConstants.radiusM),
          border: Border.all(
            color: isDark ? AppColors.dividerDark : AppColors.dividerLight,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$completedCount completed task${completedCount > 1 ? 's' : ''}',
              style: TextStyle(
                fontSize: 14,
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
            TextButton.icon(
              onPressed: onClearCompleted,
              icon: const Icon(
                Icons.delete_sweep_outlined,
                size: LayoutConstants.iconM,
                color: AppColors.error,
              ),
              label: const Text(
                AppStrings.clearCompleted,
                style: TextStyle(
                  color: AppColors.error,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
