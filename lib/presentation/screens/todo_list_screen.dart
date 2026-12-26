import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/services/snackbar_service.dart';
import '../bloc/task_bloc.dart';
import '../bloc/task_event.dart';
import '../bloc/task_state.dart';
import '../widgets/clear_completed_action_bar.dart';
import '../widgets/delete_confirmation_dialog.dart';
import '../widgets/empty_tasks_view.dart';
import '../widgets/summary_card.dart';
import '../widgets/task_filter_tab_bar.dart';
import '../widgets/task_input_bar.dart';
import '../widgets/task_search_bar.dart';
import '../widgets/task_tile.dart';
import '../widgets/todo_header.dart';

class TodoListScreen extends StatelessWidget {
  const TodoListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      body: BlocListener<TaskBloc, TaskState>(
        listener: (context, state) {
          if (state is TaskError) {
            SnackBarService.showError(context, state.message);
          }
        },
        child: SafeArea(
          child: Column(
            children: [
            const TodoHeader(),
            TaskInputBar(
              onAddTask: (title) {
                context.read<TaskBloc>().add(AddTaskEvent(title));
                SnackBarService.showSuccess(context, AppStrings.taskAdded);
              },
            ),
            BlocBuilder<TaskBloc, TaskState>(
              builder: (context, state) {
                if (state is TaskLoaded) {
                  final completedCount =
                      state.tasks.where((t) => t.isCompleted).length;
                  return Column(
                    children: [
                      if (state.tasks.isNotEmpty)
                        SummaryCard(
                          totalTasks: state.tasks.length,
                          completedTasks: completedCount,
                        ),
                      TaskSearchBar(
                        initialQuery: state.searchQuery,
                        onSearchChanged: (query) {
                          context.read<TaskBloc>().add(SearchTasksEvent(query));
                        },
                      ),
                      TaskFilterTabBar(
                        currentFilter: state.filter,
                        onFilterSelected: (filter) {
                          context.read<TaskBloc>().add(FilterTasksEvent(filter));
                        },
                      ),
                      ClearCompletedActionBar(
                        completedCount: completedCount,
                        onClearCompleted: () {
                          context
                              .read<TaskBloc>()
                              .add(const ClearCompletedTasksEvent());
                          SnackBarService.showInfo(
                              context, AppStrings.tasksCleared);
                        },
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            Expanded(
              child: BlocBuilder<TaskBloc, TaskState>(
                builder: (context, state) {
                  if (state is TaskLoading || state is TaskInitial) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is TaskLoaded) {
                    final tasks = state.filteredTasks;
                    if (tasks.isEmpty) {
                      return const EmptyTasksView();
                    }
                    return ListView.builder(
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        final task = tasks[index];
                        return TaskTile(
                          task: task,
                          onToggle: (_) {
                            context
                                .read<TaskBloc>()
                                .add(ToggleTaskEvent(task));
                          },
                          onDelete: () async {
                            final confirmed =
                                await DeleteConfirmationDialog.show(context);
                            if (confirmed == true && context.mounted) {
                              context
                                  .read<TaskBloc>()
                                  .add(DeleteTaskEvent(task.id));
                              SnackBarService.showInfo(
                                  context, AppStrings.taskDeleted);
                            }
                          },
                        );
                      },
                    );
                  } else if (state is TaskError) {
                    return Center(
                      child: Text(
                        state.message,
                        style: const TextStyle(color: AppColors.error),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );
  }
}
