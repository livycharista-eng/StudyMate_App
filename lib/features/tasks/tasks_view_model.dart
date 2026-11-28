
import 'package:flutter/foundation.dart';
import 'package:studymate/data/models/task.dart';
import 'package:studymate/data/repositories/task_repository.dart';

enum TaskFilter {
  all,
  pending,
  completed,
}

class TasksViewModel extends ChangeNotifier {
  TasksViewModel(this._repository) {
    loadTasks();
  }

  final TaskRepository _repository;

  List<Task> _tasks = [];
  TaskFilter _filter = TaskFilter.all;
  bool _isLoading = false;
  String? _errorMessage;

  List<Task> get tasks => List.unmodifiable(_tasks);

  TaskFilter get filter => _filter;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  List<Task> get filteredTasks {
    switch (_filter) {
      case TaskFilter.all:
        return _tasks;
      case TaskFilter.pending:
        return _tasks.where((task) => !task.isCompleted).toList();
      case TaskFilter.completed:
        return _tasks.where((task) => task.isCompleted).toList();
    }
  }

  Future<void> loadTasks() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _tasks = await _repository.getAllTasks();
    } catch (e) {
      _errorMessage = 'Failed to load tasks.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setFilter(TaskFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  Future<void> addTask(Task task) async {
  debugPrint('ADD TASK: Started');

  try {
    await _repository.addTask(task);
    debugPrint('ADD TASK: Firestore save successful');

    await loadTasks();
    debugPrint('ADD TASK: Reload tasks successful');

    _errorMessage = null;
  } catch (e, stackTrace) {
    _errorMessage = 'Failed to add task.';

    debugPrint('ADD TASK ERROR: $e');
    debugPrint('STACK TRACE: $stackTrace');

    notifyListeners();
    rethrow;
  }
}

  Future<void> updateTask(Task task) async {
    try {
      await _repository.updateTask(task);
      await loadTasks();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to update task.';
      notifyListeners();
      rethrow;
    }
  }

  Future<void> deleteTask(String id) async {
    try {
      await _repository.deleteTask(id);
      await loadTasks();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to delete task.';
      notifyListeners();
      rethrow;
    }
  }

  Future<void> toggleTaskCompletion(Task task) async {
    final updatedTask = task.copyWith(
      isCompleted: !task.isCompleted,
    );

    await updateTask(updatedTask);
  }

  int get totalTasks => _tasks.length;

  int get completedTasks =>
      _tasks.where((task) => task.isCompleted).length;

  int get pendingTasks =>
      _tasks.where((task) => !task.isCompleted).length;
}
