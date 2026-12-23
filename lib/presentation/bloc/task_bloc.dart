import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/task.dart';
import '../../domain/usecases/add_task.dart';
import '../../domain/usecases/clear_completed_tasks.dart';
import '../../domain/usecases/delete_task.dart';
import '../../domain/usecases/get_tasks.dart';
import '../../domain/usecases/toggle_task.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final GetTasks getTasks;
  final AddTask addTask;
  final ToggleTask toggleTask;
  final DeleteTask deleteTask;
  final ClearCompletedTasks clearCompletedTasks;

  TaskBloc({
    required this.getTasks,
    required this.addTask,
    required this.toggleTask,
    required this.deleteTask,
    required this.clearCompletedTasks,
  }) : super(const TaskInitial()) {
    on<LoadTasksEvent>(_onLoadTasks);
    on<AddTaskEvent>(_onAddTask);
    on<ToggleTaskEvent>(_onToggleTask);
    on<DeleteTaskEvent>(_onDeleteTask);
    on<ClearCompletedTasksEvent>(_onClearCompletedTasks);
    on<FilterTasksEvent>(_onFilterTasks);
    on<SearchTasksEvent>(_onSearchTasks);
  }

  Future<void> _onLoadTasks(
    LoadTasksEvent event,
    Emitter<TaskState> emit,
  ) async {
    emit(const TaskLoading());
    try {
      final tasks = await getTasks();
      emit(TaskLoaded(tasks: tasks));
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onAddTask(
    AddTaskEvent event,
    Emitter<TaskState> emit,
  ) async {
    if (event.title.trim().isEmpty) return;
    try {
      final newTask = Task(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: event.title.trim(),
        createdAt: DateTime.now(),
      );
      await addTask(newTask);
      final updatedTasks = await getTasks();
      if (state is TaskLoaded) {
        final currentState = state as TaskLoaded;
        emit(currentState.copyWith(tasks: updatedTasks));
      } else {
        emit(TaskLoaded(tasks: updatedTasks));
      }
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onToggleTask(
    ToggleTaskEvent event,
    Emitter<TaskState> emit,
  ) async {
    try {
      await toggleTask(event.task);
      final updatedTasks = await getTasks();
      if (state is TaskLoaded) {
        final currentState = state as TaskLoaded;
        emit(currentState.copyWith(tasks: updatedTasks));
      } else {
        emit(TaskLoaded(tasks: updatedTasks));
      }
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onDeleteTask(
    DeleteTaskEvent event,
    Emitter<TaskState> emit,
  ) async {
    try {
      await deleteTask(event.id);
      final updatedTasks = await getTasks();
      if (state is TaskLoaded) {
        final currentState = state as TaskLoaded;
        emit(currentState.copyWith(tasks: updatedTasks));
      } else {
        emit(TaskLoaded(tasks: updatedTasks));
      }
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> _onClearCompletedTasks(
    ClearCompletedTasksEvent event,
    Emitter<TaskState> emit,
  ) async {
    try {
      await clearCompletedTasks();
      final updatedTasks = await getTasks();
      if (state is TaskLoaded) {
        final currentState = state as TaskLoaded;
        emit(currentState.copyWith(tasks: updatedTasks));
      } else {
        emit(TaskLoaded(tasks: updatedTasks));
      }
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  void _onFilterTasks(
    FilterTasksEvent event,
    Emitter<TaskState> emit,
  ) {
    if (state is TaskLoaded) {
      final currentState = state as TaskLoaded;
      emit(currentState.copyWith(filter: event.filter));
    }
  }

  void _onSearchTasks(
    SearchTasksEvent event,
    Emitter<TaskState> emit,
  ) {
    if (state is TaskLoaded) {
      final currentState = state as TaskLoaded;
      emit(currentState.copyWith(searchQuery: event.query));
    }
  }
}
