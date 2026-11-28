
import 'package:hive/hive.dart';

class StudySession {
  final String id;
  final DateTime startedAt;
  final int durationSeconds;
  final bool isCompleted;

  const StudySession({
    required this.id,
    required this.startedAt,
    required this.durationSeconds,
    required this.isCompleted,
  });
}

class StudySessionAdapter extends TypeAdapter<StudySession> {
  @override
  final int typeId = 2;

  @override
  StudySession read(BinaryReader reader) {
    final fieldCount = reader.readByte();
    final fields = <int, dynamic>{};

    for (var i = 0; i < fieldCount; i++) {
      final key = reader.readByte();
      fields[key] = reader.read();
    }

    return StudySession(
      id: fields[0] as String,
      startedAt: DateTime.fromMillisecondsSinceEpoch(
        fields[1] as int,
      ),
      durationSeconds: fields[2] as int,
      isCompleted: fields[3] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, StudySession obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.startedAt.millisecondsSinceEpoch)
      ..writeByte(2)
      ..write(obj.durationSeconds)
      ..writeByte(3)
      ..write(obj.isCompleted);
  }
}
