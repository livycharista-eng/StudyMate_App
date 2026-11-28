
import 'package:hive/hive.dart';

class ScheduleItem {
  final String id;
  final String subject;
  final String room;
  final String day;
  final String startTime;
  final String endTime;

  const ScheduleItem({
    required this.id,
    required this.subject,
    required this.room,
    required this.day,
    required this.startTime,
    required this.endTime,
  });

  ScheduleItem copyWith({
    String? subject,
    String? room,
    String? day,
    String? startTime,
    String? endTime,
  }) {
    return ScheduleItem(
      id: id,
      subject: subject ?? this.subject,
      room: room ?? this.room,
      day: day ?? this.day,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
    );
  }
}

class ScheduleItemAdapter extends TypeAdapter<ScheduleItem> {
  @override
  final int typeId = 1;

  @override
  ScheduleItem read(BinaryReader reader) {
    final fieldCount = reader.readByte();
    final fields = <int, dynamic>{};

    for (var i = 0; i < fieldCount; i++) {
      final key = reader.readByte();
      fields[key] = reader.read();
    }

    return ScheduleItem(
      id: fields[0] as String,
      subject: fields[1] as String,
      room: fields[2] as String,
      day: fields[3] as String,
      startTime: fields[4] as String,
      endTime: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, ScheduleItem obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.subject)
      ..writeByte(2)
      ..write(obj.room)
      ..writeByte(3)
      ..write(obj.day)
      ..writeByte(4)
      ..write(obj.startTime)
      ..writeByte(5)
      ..write(obj.endTime);
  }
}
