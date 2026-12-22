import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:warriourapp/core/errors/exceptions.dart';
import 'package:warriourapp/core/storage/storage_client.dart';
import 'package:warriourapp/data/datasources/task_local_datasource_impl.dart';
import 'package:warriourapp/data/models/task_model.dart';

class MockStorageClient extends Mock implements StorageClient {}

void main() {
  late TaskLocalDataSourceImpl dataSource;
  late MockStorageClient mockStorageClient;

  setUp(() {
    mockStorageClient = MockStorageClient();
    dataSource = TaskLocalDataSourceImpl(storageClient: mockStorageClient);
  });

  final tCreatedAt = DateTime.parse('2026-01-01T00:00:00.000Z');
  final tTaskModel = TaskModel(
    id: '1',
    title: 'Test Task',
    isCompleted: false,
    createdAt: tCreatedAt,
  );
  final tTaskModelList = [tTaskModel];
  final tJsonStringList = [json.encode(tTaskModel.toJson())];

  group('getTasks', () {
    test('should return empty list when storageClient returns null', () async {
      when(() => mockStorageClient.getStringList(cachedTasksKey))
          .thenAnswer((_) async => null);

      final result = await dataSource.getTasks();

      expect(result, equals([]));
      verify(() => mockStorageClient.getStringList(cachedTasksKey)).called(1);
    });

    test('should return list of TaskModel when storageClient returns cached string list', () async {
      when(() => mockStorageClient.getStringList(cachedTasksKey))
          .thenAnswer((_) async => tJsonStringList);

      final result = await dataSource.getTasks();

      expect(result, equals(tTaskModelList));
      verify(() => mockStorageClient.getStringList(cachedTasksKey)).called(1);
    });

    test('should throw CacheException when storageClient throws error', () async {
      when(() => mockStorageClient.getStringList(cachedTasksKey))
          .thenThrow(Exception('Storage error'));

      expect(() => dataSource.getTasks(), throwsA(isA<CacheException>()));
    });
  });

  group('cacheTask', () {
    test('should add new task and update storageClient', () async {
      when(() => mockStorageClient.getStringList(cachedTasksKey))
          .thenAnswer((_) async => []);
      when(() => mockStorageClient.setStringList(cachedTasksKey, any()))
          .thenAnswer((_) async => true);

      await dataSource.cacheTask(tTaskModel);

      verify(() => mockStorageClient.setStringList(cachedTasksKey, tJsonStringList)).called(1);
    });

    test('should update existing task and save updated list to storageClient', () async {
      final updatedTask = tTaskModel.copyWith(title: 'Updated Title');
      when(() => mockStorageClient.getStringList(cachedTasksKey))
          .thenAnswer((_) async => tJsonStringList);
      when(() => mockStorageClient.setStringList(cachedTasksKey, any()))
          .thenAnswer((_) async => true);

      await dataSource.cacheTask(TaskModel.fromEntity(updatedTask));

      final expectedJsonList = [json.encode(TaskModel.fromEntity(updatedTask).toJson())];
      verify(() => mockStorageClient.setStringList(cachedTasksKey, expectedJsonList)).called(1);
    });

    test('should throw CacheException when storageClient setStringList fails', () async {
      when(() => mockStorageClient.getStringList(cachedTasksKey))
          .thenAnswer((_) async => []);
      when(() => mockStorageClient.setStringList(cachedTasksKey, any()))
          .thenThrow(Exception('Storage error'));

      expect(() => dataSource.cacheTask(tTaskModel), throwsA(isA<CacheException>()));
    });
  });

  group('deleteTask', () {
    test('should remove task from list and save to storageClient', () async {
      when(() => mockStorageClient.getStringList(cachedTasksKey))
          .thenAnswer((_) async => tJsonStringList);
      when(() => mockStorageClient.setStringList(cachedTasksKey, any()))
          .thenAnswer((_) async => true);

      await dataSource.deleteTask('1');

      verify(() => mockStorageClient.setStringList(cachedTasksKey, [])).called(1);
    });
  });

  group('clearCompletedTasks', () {
    test('should remove completed tasks and save to storageClient', () async {
      final completedTask = TaskModel(
        id: '2',
        title: 'Completed Task',
        isCompleted: true,
        createdAt: tCreatedAt,
      );
      final jsonList = [
        json.encode(tTaskModel.toJson()),
        json.encode(completedTask.toJson()),
      ];

      when(() => mockStorageClient.getStringList(cachedTasksKey))
          .thenAnswer((_) async => jsonList);
      when(() => mockStorageClient.setStringList(cachedTasksKey, any()))
          .thenAnswer((_) async => true);

      await dataSource.clearCompletedTasks();

      verify(() => mockStorageClient.setStringList(cachedTasksKey, [json.encode(tTaskModel.toJson())])).called(1);
    });
  });
}
