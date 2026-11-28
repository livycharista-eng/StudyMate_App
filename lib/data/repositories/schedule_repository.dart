
import 'package:studymate/data/models/schedule_item.dart';
import 'package:studymate/data/services/firestore_service.dart';

class ScheduleRepository {
  ScheduleRepository({FirestoreService? firestoreService})
      : _firestoreService = firestoreService ?? FirestoreService();

  final FirestoreService _firestoreService;

  // Convert Firestore document to ScheduleItem
  ScheduleItem _scheduleFromMap(Map<String, dynamic> data) {
    return ScheduleItem(
      id: data['id'] as String,
      subject: data['subject'] as String? ?? '',
      room: data['room'] as String? ?? '',
      day: data['day'] as String? ?? '',
      startTime: data['startTime'] as String? ?? '',
      endTime: data['endTime'] as String? ?? '',
    );
  }

  // Convert ScheduleItem to Firestore document
  Map<String, dynamic> _scheduleToMap(ScheduleItem schedule) {
    return {
      'id': schedule.id,
      'subject': schedule.subject,
      'room': schedule.room,
      'day': schedule.day,
      'startTime': schedule.startTime,
      'endTime': schedule.endTime,
    };
  }

  // Get all schedules
  Future<List<ScheduleItem>> getAllSchedules() async {
    final snapshot = await _firestoreService.schedules.get();

    return snapshot.docs
        .map((doc) => _scheduleFromMap(doc.data()))
        .toList();
  }

  // Add a schedule
  Future<void> addSchedule(ScheduleItem schedule) async {
    await _firestoreService.schedules
        .doc(schedule.id)
        .set(_scheduleToMap(schedule));
  }

  // Update a schedule
  Future<void> updateSchedule(ScheduleItem schedule) async {
    await _firestoreService.schedules
        .doc(schedule.id)
        .set(_scheduleToMap(schedule));
  }

  // Delete a schedule
  Future<void> deleteSchedule(String id) async {
    await _firestoreService.schedules.doc(id).delete();
  }

  // Get schedule by ID
  Future<ScheduleItem?> getScheduleById(String id) async {
    final doc = await _firestoreService.schedules.doc(id).get();

    if (!doc.exists || doc.data() == null) {
      return null;
    }

    return _scheduleFromMap(doc.data()!);
  }
}
