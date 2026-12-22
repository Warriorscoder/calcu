enum TaskFilter {
  all,
  pending,
  completed;

  bool matches(bool isCompleted) {
    switch (this) {
      case TaskFilter.all:
        return true;
      case TaskFilter.pending:
        return !isCompleted;
      case TaskFilter.completed:
        return isCompleted;
    }
  }
}
