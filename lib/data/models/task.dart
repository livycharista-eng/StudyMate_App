
import 'package:hive/hive.dart';

enum TaskPriority {
  low,
  medium,
  high,
}

class Task {
  final String id;
  final String title;
  final String subject;
  final String description;
  final DateTime dueDate;
  final TaskPriority priority;
  final bool isCompleted;

  const Task({
    required this.id,
    required this.title,
    required this.subject,
    required this.description,
    required this.dueDate,
    required this.priority,
    this.isCompleted = false,
  });

  Task copyWith({
    String? title,
    String? subject,
    String? description,
    DateTime? dueDate,
    TaskPriority? priority,
    bool? isCompleted,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      priority: priority ?? this.priority,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

class TaskAdapter extends TypeAdapter<Task> {
  @override
  final int typeId = 0;

  @override
  Task read(BinaryReader reader) {
    final fieldCount = reader.readByte();
    final fields = <int, dynamic>{};

    for (var i = 0; i < fieldCount; i++) {
      final key = reader.readByte();
      final value = reader.read();
      fields[key] = value;
    }

    return Task(
      id: fields[0] as String,
      title: fields[1] as String,
      subject: fields[2] as String,
      description: fields[3] as String,
      dueDate: DateTime.fromMillisecondsSinceEpoch(
        fields[4] as int,
      ),
      priority: TaskPriority.values[fields[5] as int],
      isCompleted: fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, Task obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.subject)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.dueDate.millisecondsSinceEpoch)
      ..writeByte(5)
      ..write(obj.priority.index)
      ..writeByte(6)
      ..write(obj.isCompleted);
  }
}
