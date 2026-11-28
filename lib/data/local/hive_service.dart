
import 'package:hive_flutter/hive_flutter.dart';

import 'package:studymate/data/models/task.dart';
import 'package:studymate/data/models/schedule_item.dart';
import 'package:studymate/data/models/study_session.dart';

class HiveService {
  HiveService._();

  static const String taskBoxName = 'tasks';
  static const String scheduleBoxName = 'schedule';
  static const String studySessionBoxName = 'study_sessions';
  static Box<dynamic> get profileBox {
  return Hive.box<dynamic>('profile');
}

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register Task adapter
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TaskAdapter());
    }

    // Register ScheduleItem adapter
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(ScheduleItemAdapter());
    }

    // Register StudySession adapter
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(StudySessionAdapter());
    }

    // Open Hive boxes
    await Hive.openBox<Task>(taskBoxName);
    await Hive.openBox<ScheduleItem>(scheduleBoxName);
    await Hive.openBox<StudySession>(studySessionBoxName);
    await Hive.openBox<dynamic>('profile');
  }

  // Task box
  static Box<Task> get taskBox {
    return Hive.box<Task>(taskBoxName);
  }

  // Schedule box
  static Box<ScheduleItem> get scheduleBox {
    return Hive.box<ScheduleItem>(scheduleBoxName);
  }

  // Study session box
  static Box<StudySession> get studySessionBox {
    return Hive.box<StudySession>(studySessionBoxName);
  }
  
}
