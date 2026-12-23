import 'package:equatable/equatable.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/task_filter.dart';

abstract class TaskEvent extends Equatable {
  const TaskEvent();

  @override
  List<Object?> get props => [];
}

class LoadTasksEvent extends TaskEvent {
  const LoadTasksEvent();
}

class AddTaskEvent extends TaskEvent {
  final String title;

  const AddTaskEvent(this.title);

  @override
  List<Object?> get props => [title];
}

class ToggleTaskEvent extends TaskEvent {
  final Task task;

  const ToggleTaskEvent(this.task);

  @override
  List<Object?> get props => [task];
}

class DeleteTaskEvent extends TaskEvent {
  final String id;

  const DeleteTaskEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class ClearCompletedTasksEvent extends TaskEvent {
  const ClearCompletedTasksEvent();
}

class FilterTasksEvent extends TaskEvent {
  final TaskFilter filter;

  const FilterTasksEvent(this.filter);

  @override
  List<Object?> get props => [filter];
}

class SearchTasksEvent extends TaskEvent {
  final String query;

  const SearchTasksEvent(this.query);

  @override
  List<Object?> get props => [query];
}
