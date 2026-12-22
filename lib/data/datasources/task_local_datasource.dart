import '../models/task_model.dart';

abstract class TaskLocalDataSource {
  Future<List<TaskModel>> getTasks();
  Future<void> cacheTask(TaskModel task);
  Future<void> cacheTasks(List<TaskModel> tasks);
  Future<void> deleteTask(String id);
  Future<void> clearCompletedTasks();
}
