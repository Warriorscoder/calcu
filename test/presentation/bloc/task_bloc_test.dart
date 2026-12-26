import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:warriourapp/domain/entities/task.dart';
import 'package:warriourapp/domain/entities/task_filter.dart';
import 'package:warriourapp/domain/usecases/add_task.dart';
import 'package:warriourapp/domain/usecases/clear_completed_tasks.dart';
import 'package:warriourapp/domain/usecases/delete_task.dart';
import 'package:warriourapp/domain/usecases/get_tasks.dart';
import 'package:warriourapp/domain/usecases/toggle_task.dart';
import 'package:warriourapp/presentation/bloc/bloc.dart';

class MockGetTasks extends Mock implements GetTasks {}
class MockAddTask extends Mock implements AddTask {}
class MockToggleTask extends Mock implements ToggleTask {}
class MockDeleteTask extends Mock implements DeleteTask {}
class MockClearCompletedTasks extends Mock implements ClearCompletedTasks {}

void main() {
  late TaskBloc taskBloc;
  late MockGetTasks mockGetTasks;
  late MockAddTask mockAddTask;
  late MockToggleTask mockToggleTask;
  late MockDeleteTask mockDeleteTask;
  late MockClearCompletedTasks mockClearCompletedTasks;

  final tTask = Task(
    id: '1',
    title: 'Test Task',
    isCompleted: false,
    createdAt: DateTime.parse('2026-01-01T00:00:00.000Z'),
  );

  setUpAll(() {
    registerFallbackValue(tTask);
  });

  setUp(() {
    mockGetTasks = MockGetTasks();
    mockAddTask = MockAddTask();
    mockToggleTask = MockToggleTask();
    mockDeleteTask = MockDeleteTask();
    mockClearCompletedTasks = MockClearCompletedTasks();

    taskBloc = TaskBloc(
      getTasks: mockGetTasks,
      addTask: mockAddTask,
      toggleTask: mockToggleTask,
      deleteTask: mockDeleteTask,
      clearCompletedTasks: mockClearCompletedTasks,
    );
  });

  tearDown(() {
    taskBloc.close();
  });

  test('initial state should be TaskInitial', () {
    expect(taskBloc.state, equals(const TaskInitial()));
  });

  group('LoadTasksEvent', () {
    blocTest<TaskBloc, TaskState>(
      'should emit [TaskLoading, TaskLoaded] when getTasks succeeds',
      build: () {
        when(() => mockGetTasks()).thenAnswer((_) async => [tTask]);
        return taskBloc;
      },
      act: (bloc) => bloc.add(const LoadTasksEvent()),
      expect: () => [
        const TaskLoading(),
        TaskLoaded(tasks: [tTask]),
      ],
    );

    blocTest<TaskBloc, TaskState>(
      'should emit [TaskLoading, TaskError] when getTasks fails',
      build: () {
        when(() => mockGetTasks()).thenThrow(Exception('Failed to load tasks'));
        return taskBloc;
      },
      act: (bloc) => bloc.add(const LoadTasksEvent()),
      expect: () => [
        const TaskLoading(),
        isA<TaskError>(),
      ],
    );
  });

  group('AddTaskEvent', () {
    blocTest<TaskBloc, TaskState>(
      'should call AddTask use case and reload tasks',
      build: () {
        when(() => mockAddTask(any())).thenAnswer((_) async {});
        when(() => mockGetTasks()).thenAnswer((_) async => [tTask]);
        return taskBloc;
      },
      act: (bloc) => bloc.add(const AddTaskEvent('Test Task')),
      expect: () => [
        TaskLoaded(tasks: [tTask]),
      ],
      verify: (_) {
        verify(() => mockAddTask(any())).called(1);
        verify(() => mockGetTasks()).called(1);
      },
    );
  });

  group('ToggleTaskEvent', () {
    blocTest<TaskBloc, TaskState>(
      'should call ToggleTask use case and reload tasks',
      build: () {
        when(() => mockToggleTask(any())).thenAnswer((_) async {});
        when(() => mockGetTasks()).thenAnswer((_) async => [tTask]);
        return taskBloc;
      },
      act: (bloc) => bloc.add(ToggleTaskEvent(tTask)),
      expect: () => [
        TaskLoaded(tasks: [tTask]),
      ],
      verify: (_) {
        verify(() => mockToggleTask(tTask)).called(1);
        verify(() => mockGetTasks()).called(1);
      },
    );
  });

  group('DeleteTaskEvent', () {
    blocTest<TaskBloc, TaskState>(
      'should call DeleteTask use case and reload tasks',
      build: () {
        when(() => mockDeleteTask(any())).thenAnswer((_) async {});
        when(() => mockGetTasks()).thenAnswer((_) async => []);
        return taskBloc;
      },
      act: (bloc) => bloc.add(const DeleteTaskEvent('1')),
      expect: () => [
        const TaskLoaded(tasks: []),
      ],
      verify: (_) {
        verify(() => mockDeleteTask('1')).called(1);
        verify(() => mockGetTasks()).called(1);
      },
    );
  });

  group('ClearCompletedTasksEvent', () {
    blocTest<TaskBloc, TaskState>(
      'should call ClearCompletedTasks use case and reload tasks',
      build: () {
        when(() => mockClearCompletedTasks()).thenAnswer((_) async {});
        when(() => mockGetTasks()).thenAnswer((_) async => [tTask]);
        return taskBloc;
      },
      act: (bloc) => bloc.add(const ClearCompletedTasksEvent()),
      expect: () => [
        TaskLoaded(tasks: [tTask]),
      ],
      verify: (_) {
        verify(() => mockClearCompletedTasks()).called(1);
        verify(() => mockGetTasks()).called(1);
      },
    );
  });

  group('FilterTasksEvent', () {
    final tCompletedTask = Task(
      id: '2',
      title: 'Completed Task',
      isCompleted: true,
      createdAt: DateTime.parse('2026-01-01T00:00:00.000Z'),
    );

    blocTest<TaskBloc, TaskState>(
      'should update filter state to pending and completed correctly',
      build: () => taskBloc,
      seed: () => TaskLoaded(tasks: [tTask, tCompletedTask]),
      act: (bloc) => bloc.add(const FilterTasksEvent(TaskFilter.pending)),
      expect: () => [
        TaskLoaded(tasks: [tTask, tCompletedTask], filter: TaskFilter.pending),
      ],
      verify: (bloc) {
        final state = bloc.state as TaskLoaded;
        expect(state.filteredTasks, equals([tTask]));
      },
    );

    blocTest<TaskBloc, TaskState>(
      'should return completed tasks when filter is set to completed',
      build: () => taskBloc,
      seed: () => TaskLoaded(tasks: [tTask, tCompletedTask]),
      act: (bloc) => bloc.add(const FilterTasksEvent(TaskFilter.completed)),
      expect: () => [
        TaskLoaded(tasks: [tTask, tCompletedTask], filter: TaskFilter.completed),
      ],
      verify: (bloc) {
        final state = bloc.state as TaskLoaded;
        expect(state.filteredTasks, equals([tCompletedTask]));
      },
    );
  });

  group('SearchTasksEvent', () {
    final tTask1 = Task(
      id: '1',
      title: 'Buy Groceries',
      isCompleted: false,
      createdAt: DateTime.parse('2026-01-01T00:00:00.000Z'),
    );
    final tTask2 = Task(
      id: '2',
      title: 'Read Book',
      isCompleted: false,
      createdAt: DateTime.parse('2026-01-01T00:00:00.000Z'),
    );

    blocTest<TaskBloc, TaskState>(
      'should filter tasks by search query case-insensitively',
      build: () => taskBloc,
      seed: () => TaskLoaded(tasks: [tTask1, tTask2]),
      act: (bloc) => bloc.add(const SearchTasksEvent('groceries')),
      expect: () => [
        TaskLoaded(tasks: [tTask1, tTask2], searchQuery: 'groceries'),
      ],
      verify: (bloc) {
        final state = bloc.state as TaskLoaded;
        expect(state.filteredTasks, equals([tTask1]));
      },
    );

    blocTest<TaskBloc, TaskState>(
      'should return empty filtered tasks when query matches nothing',
      build: () => taskBloc,
      seed: () => TaskLoaded(tasks: [tTask1, tTask2]),
      act: (bloc) => bloc.add(const SearchTasksEvent('nonexistent')),
      expect: () => [
        TaskLoaded(tasks: [tTask1, tTask2], searchQuery: 'nonexistent'),
      ],
      verify: (bloc) {
        final state = bloc.state as TaskLoaded;
        expect(state.filteredTasks, isEmpty);
      },
    );
  });

  group('FilterTasksEvent & SearchTasksEvent', () {
    blocTest<TaskBloc, TaskState>(
      'should update filter and search query when state is TaskLoaded',
      build: () {
        when(() => mockGetTasks()).thenAnswer((_) async => [tTask]);
        return taskBloc;
      },
      seed: () => TaskLoaded(tasks: [tTask]),
      act: (bloc) {
        bloc.add(const FilterTasksEvent(TaskFilter.pending));
        bloc.add(const SearchTasksEvent('Test'));
      },
      expect: () => [
        TaskLoaded(tasks: [tTask], filter: TaskFilter.pending),
        TaskLoaded(tasks: [tTask], filter: TaskFilter.pending, searchQuery: 'Test'),
      ],
    );
  });
}
