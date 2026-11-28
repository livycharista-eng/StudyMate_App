
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:studymate/data/models/task.dart';
import 'package:studymate/data/services/firestore_service.dart';

class TaskRepository {
  TaskRepository({FirestoreService? firestoreService})
      : _firestoreService = firestoreService ?? FirestoreService();

  final FirestoreService _firestoreService;

  // Convert Firestore document to Task
  Task _taskFromMap(Map<String, dynamic> data) {
    final priorityName = data['priority'] as String? ?? 'medium';

    final priority = TaskPriority.values.firstWhere(
      (value) => value.name == priorityName,
      orElse: () => TaskPriority.medium,
    );

    final dueDateValue = data['dueDate'];

    return Task(
      id: data['id'] as String,
      title: data['title'] as String? ?? '',
      subject: data['subject'] as String? ?? '',
      description: data['description'] as String? ?? '',
      dueDate: dueDateValue is Timestamp
          ? dueDateValue.toDate()
          : DateTime.tryParse(dueDateValue?.toString() ?? '') ??
              DateTime.now(),
      priority: priority,
      isCompleted: data['isCompleted'] as bool? ?? false,
    );
  }

  // Convert Task to Firestore document
  Map<String, dynamic> _taskToMap(Task task) {
    return {
      'id': task.id,
      'title': task.title,
      'subject': task.subject,
      'description': task.description,
      'dueDate': Timestamp.fromDate(task.dueDate),
      'priority': task.priority.name,
      'isCompleted': task.isCompleted,
    };
  }

  // Get all tasks
  Future<List<Task>> getAllTasks() async {
    final snapshot = await _firestoreService.tasks.get();

    return snapshot.docs
        .map((doc) => _taskFromMap(doc.data()))
        .toList();
  }

  // Add a new task
  Future<void> addTask(Task task) async {
    await _firestoreService.tasks
        .doc(task.id)
        .set(_taskToMap(task));
  }

  // Update an existing task
  Future<void> updateTask(Task task) async {
    await _firestoreService.tasks
        .doc(task.id)
        .set(_taskToMap(task));
  }

  // Delete a task
  Future<void> deleteTask(String id) async {
    await _firestoreService.tasks.doc(id).delete();
  }

  // Get a task by ID
  Future<Task?> getTaskById(String id) async {
    final doc = await _firestoreService.tasks.doc(id).get();

    if (!doc.exists || doc.data() == null) {
      return null;
    }

    return _taskFromMap(doc.data()!);
  }
}
