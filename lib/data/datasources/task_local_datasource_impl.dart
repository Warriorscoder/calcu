import 'dart:convert';
import '../../core/errors/exceptions.dart';
import '../../core/storage/storage_client.dart';
import '../models/task_model.dart';
import 'task_local_datasource.dart';

const String cachedTasksKey = 'CACHED_TASKS';

class TaskLocalDataSourceImpl implements TaskLocalDataSource {
  final StorageClient storageClient;

  TaskLocalDataSourceImpl({required this.storageClient});

  @override
  Future<List<TaskModel>> getTasks() async {
    try {
      final jsonStringList = await storageClient.getStringList(cachedTasksKey);
      if (jsonStringList == null) {
        return [];
      }
      return jsonStringList
          .map((jsonStr) =>
              TaskModel.fromJson(json.decode(jsonStr) as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw CacheException('Failed to get tasks from storage: $e');
    }
  }

  @override
  Future<void> cacheTask(TaskModel task) async {
    try {
      final tasks = await getTasks();
      final index = tasks.indexWhere((t) => t.id == task.id);
      if (index >= 0) {
        tasks[index] = task;
      } else {
        tasks.add(task);
      }
      await cacheTasks(tasks);
    } catch (e) {
      throw CacheException('Failed to cache task: $e');
    }
  }

  @override
  Future<void> cacheTasks(List<TaskModel> tasks) async {
    try {
      final jsonStringList =
          tasks.map((task) => json.encode(task.toJson())).toList();
      await storageClient.setStringList(cachedTasksKey, jsonStringList);
    } catch (e) {
      throw CacheException('Failed to cache tasks list: $e');
    }
  }

  @override
  Future<void> deleteTask(String id) async {
    try {
      final tasks = await getTasks();
      tasks.removeWhere((task) => task.id == id);
      await cacheTasks(tasks);
    } catch (e) {
      throw CacheException('Failed to delete task: $e');
    }
  }

  @override
  Future<void> clearCompletedTasks() async {
    try {
      final tasks = await getTasks();
      tasks.removeWhere((task) => task.isCompleted);
      await cacheTasks(tasks);
    } catch (e) {
      throw CacheException('Failed to clear completed tasks: $e');
    }
  }
}
