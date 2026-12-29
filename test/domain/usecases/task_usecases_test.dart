import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:warriourapp/domain/entities/task.dart';
import 'package:warriourapp/domain/repositories/task_repository.dart';
import 'package:warriourapp/domain/usecases/add_task.dart';
import 'package:warriourapp/domain/usecases/clear_completed_tasks.dart';
import 'package:warriourapp/domain/usecases/delete_task.dart';
import 'package:warriourapp/domain/usecases/get_tasks.dart';
import 'package:warriourapp/domain/usecases/toggle_task.dart';

class MockTaskRepository extends Mock implements TaskRepository {}

void main() {
  late MockTaskRepository mockRepository;
  late GetTasks getTasks;
  late AddTask addTask;
  late ToggleTask toggleTask;
  late DeleteTask deleteTask;
  late ClearCompletedTasks clearCompletedTasks;

  final tTask = Task(
    id: '1',
    title: 'Test Task',
    isCompleted: false,
    createdAt: DateTime(2025, 1, 1),
  );

  setUp(() {
    mockRepository = MockTaskRepository();
    getTasks = GetTasks(mockRepository);
    addTask = AddTask(mockRepository);
    toggleTask = ToggleTask(mockRepository);
    deleteTask = DeleteTask(mockRepository);
    clearCompletedTasks = ClearCompletedTasks(mockRepository);
    registerFallbackValue(tTask);
  });

  group('GetTasks UseCase', () {
    test('should get tasks from the repository', () async {
      when(() => mockRepository.getTasks()).thenAnswer((_) async => [tTask]);

      final result = await getTasks();

      expect(result, equals([tTask]));
      verify(() => mockRepository.getTasks()).called(1);
    });
  });

  group('AddTask UseCase', () {
    test('should call repository.addTask with correct task', () async {
      when(() => mockRepository.addTask(any())).thenAnswer((_) async {});

      await addTask(tTask);

      verify(() => mockRepository.addTask(tTask)).called(1);
    });
  });

  group('ToggleTask UseCase', () {
    test('should update task with toggled completion status', () async {
      when(() => mockRepository.updateTask(any())).thenAnswer((_) async {});

      await toggleTask(tTask);

      verify(() => mockRepository.updateTask(
            any(
              that: isA<Task>()
                  .having((t) => t.id, 'id', tTask.id)
                  .having((t) => t.isCompleted, 'isCompleted', true),
            ),
          )).called(1);
    });
  });

  group('DeleteTask UseCase', () {
    test('should call repository.deleteTask with correct id', () async {
      when(() => mockRepository.deleteTask(any())).thenAnswer((_) async {});

      await deleteTask('1');

      verify(() => mockRepository.deleteTask('1')).called(1);
    });
  });

  group('ClearCompletedTasks UseCase', () {
    test('should call repository.clearCompletedTasks', () async {
      when(() => mockRepository.clearCompletedTasks())
          .thenAnswer((_) async {});

      await clearCompletedTasks();

      verify(() => mockRepository.clearCompletedTasks()).called(1);
    });
  });
}
