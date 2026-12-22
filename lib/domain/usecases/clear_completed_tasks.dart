import '../repositories/task_repository.dart';

class ClearCompletedTasks {
  final TaskRepository repository;

  const ClearCompletedTasks(this.repository);

  Future<void> call() async {
    return repository.clearCompletedTasks();
  }
}
