import 'package:equatable/equatable.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/task_filter.dart';

abstract class TaskState extends Equatable {
  const TaskState();

  @override
  List<Object?> get props => [];
}

class TaskInitial extends TaskState {
  const TaskInitial();
}

class TaskLoading extends TaskState {
  const TaskLoading();
}

class TaskLoaded extends TaskState {
  final List<Task> tasks;
  final TaskFilter filter;
  final String searchQuery;

  const TaskLoaded({
    required this.tasks,
    this.filter = TaskFilter.all,
    this.searchQuery = '',
  });

  List<Task> get filteredTasks {
    return tasks.where((task) {
      final matchesFilter = filter.matches(task.isCompleted);
      final matchesSearch = searchQuery.isEmpty ||
          task.title.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesFilter && matchesSearch;
    }).toList();
  }

  TaskLoaded copyWith({
    List<Task>? tasks,
    TaskFilter? filter,
    String? searchQuery,
  }) {
    return TaskLoaded(
      tasks: tasks ?? this.tasks,
      filter: filter ?? this.filter,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [tasks, filter, searchQuery];
}

class TaskError extends TaskState {
  final String message;

  const TaskError(this.message);

  @override
  List<Object?> get props => [message];
}
