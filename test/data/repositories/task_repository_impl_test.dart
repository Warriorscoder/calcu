import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:warriourapp/data/datasources/task_local_datasource.dart';
import 'package:warriourapp/data/models/task_model.dart';
import 'package:warriourapp/data/repositories/task_repository_impl.dart';
import 'package:warriourapp/domain/entities/task.dart';

class MockTaskLocalDataSource extends Mock implements TaskLocalDataSource {}

void main() {
  late TaskRepositoryImpl repository;
  late MockTaskLocalDataSource mockLocalDataSource;

  setUp(() {
    mockLocalDataSource = MockTaskLocalDataSource();
    repository = TaskRepositoryImpl(localDataSource: mockLocalDataSource);
    registerFallbackValue(
      TaskModel(
        id: '0',
        title: 'fallback',
        createdAt: DateTime(2026),
      ),
    );
  });

  final tCreatedAt = DateTime.parse('2026-01-01T00:00:00.000Z');
  final tTaskModel = TaskModel(
    id: '1',
    title: 'Test Task',
    isCompleted: false,
    createdAt: tCreatedAt,
  );
  final Task tTaskEntity = tTaskModel;

  group('getTasks', () {
    test('should return list of tasks from local data source', () async {
      when(() => mockLocalDataSource.getTasks())
          .thenAnswer((_) async => [tTaskModel]);

      final result = await repository.getTasks();

      expect(result, equals([tTaskModel]));
      verify(() => mockLocalDataSource.getTasks()).called(1);
    });
  });

  group('addTask', () {
    test('should call cacheTask on local data source with converted TaskModel', () async {
      when(() => mockLocalDataSource.cacheTask(any()))
          .thenAnswer((_) async {});

      await repository.addTask(tTaskEntity);

      verify(() => mockLocalDataSource.cacheTask(tTaskModel)).called(1);
    });
  });

  group('updateTask', () {
    test('should call cacheTask on local data source with converted TaskModel', () async {
      when(() => mockLocalDataSource.cacheTask(any()))
          .thenAnswer((_) async {});

      await repository.updateTask(tTaskEntity);

      verify(() => mockLocalDataSource.cacheTask(tTaskModel)).called(1);
    });
  });

  group('deleteTask', () {
    test('should call deleteTask on local data source', () async {
      when(() => mockLocalDataSource.deleteTask(any()))
          .thenAnswer((_) async {});

      await repository.deleteTask('1');

      verify(() => mockLocalDataSource.deleteTask('1')).called(1);
    });
  });

  group('clearCompletedTasks', () {
    test('should call clearCompletedTasks on local data source', () async {
      when(() => mockLocalDataSource.clearCompletedTasks())
          .thenAnswer((_) async {});

      await repository.clearCompletedTasks();

      verify(() => mockLocalDataSource.clearCompletedTasks()).called(1);
    });
  });
}
