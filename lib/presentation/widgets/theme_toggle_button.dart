import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/layout_constants.dart';
import '../bloc/theme_cubit.dart';

class ThemeToggleButton extends StatelessWidget {
  final VoidCallback? onToggle;

  const ThemeToggleButton({
    super.key,
    this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return IconButton(
      icon: Icon(
        isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
        size: LayoutConstants.iconM,
        color: isDark ? AppColors.secondary : AppColors.primary,
      ),
      tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
      onPressed: () {
        if (onToggle != null) {
          onToggle!();
        } else {
          context.read<ThemeCubit>().toggleTheme();
        }
      },
    );
  }
}
