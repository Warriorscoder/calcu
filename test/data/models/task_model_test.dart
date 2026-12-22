import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:warriourapp/data/models/task_model.dart';
import 'package:warriourapp/domain/entities/task.dart';

void main() {
  final tCreatedAt = DateTime.parse('2026-01-01T00:00:00.000Z');
  final tTaskModel = TaskModel(
    id: '1',
    title: 'Test Task',
    isCompleted: false,
    createdAt: tCreatedAt,
  );

  final tTaskEntity = Task(
    id: '1',
    title: 'Test Task',
    isCompleted: false,
    createdAt: tCreatedAt,
  );

  test('should be a subclass of Task entity', () async {
    expect(tTaskModel, isA<Task>());
  });

  group('fromJson', () {
    test('should return a valid model when JSON is provided', () async {
      final Map<String, dynamic> jsonMap = {
        'id': '1',
        'title': 'Test Task',
        'isCompleted': false,
        'createdAt': '2026-01-01T00:00:00.000Z',
      };

      final result = TaskModel.fromJson(jsonMap);

      expect(result, tTaskModel);
    });

    test('should default isCompleted to false if not provided in JSON', () async {
      final Map<String, dynamic> jsonMap = {
        'id': '1',
        'title': 'Test Task',
        'createdAt': '2026-01-01T00:00:00.000Z',
      };

      final result = TaskModel.fromJson(jsonMap);

      expect(result.isCompleted, false);
    });
  });

  group('toJson', () {
    test('should return a JSON map containing proper data', () async {
      final result = tTaskModel.toJson();

      final expectedMap = {
        'id': '1',
        'title': 'Test Task',
        'isCompleted': false,
        'createdAt': '2026-01-01T00:00:00.000Z',
      };

      expect(result, expectedMap);
    });
  });

  group('fromEntity & toEntity', () {
    test('fromEntity should create TaskModel matching Task entity', () async {
      final result = TaskModel.fromEntity(tTaskEntity);
      expect(result, tTaskModel);
    });

    test('toEntity should convert TaskModel to Task entity', () async {
      final result = tTaskModel.toEntity();
      expect(result, tTaskEntity);
    });
  });
}
