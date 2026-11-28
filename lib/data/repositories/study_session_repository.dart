
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:studymate/data/models/study_session.dart';
import 'package:studymate/data/services/firestore_service.dart';

class StudySessionRepository {
  StudySessionRepository({FirestoreService? firestoreService})
      : _firestoreService = firestoreService ?? FirestoreService();

  final FirestoreService _firestoreService;

  // Convert Firestore document to StudySession
  StudySession _sessionFromMap(Map<String, dynamic> data) {
    final startedAtValue = data['startedAt'];

    return StudySession(
      id: data['id'] as String,
      startedAt: startedAtValue is Timestamp
          ? startedAtValue.toDate()
          : DateTime.tryParse(startedAtValue?.toString() ?? '') ??
              DateTime.now(),
      durationSeconds: data['durationSeconds'] as int? ?? 0,
      isCompleted: data['isCompleted'] as bool? ?? false,
    );
  }

  // Convert StudySession to Firestore document
  Map<String, dynamic> _sessionToMap(StudySession session) {
    return {
      'id': session.id,
      'startedAt': Timestamp.fromDate(session.startedAt),
      'durationSeconds': session.durationSeconds,
      'isCompleted': session.isCompleted,
    };
  }

  // Get all study sessions
  Future<List<StudySession>> getAllSessions() async {
    final snapshot = await _firestoreService.studySessions.get();

    return snapshot.docs
        .map((doc) => _sessionFromMap(doc.data()))
        .toList();
  }

  // Add a study session
  Future<void> addSession(StudySession session) async {
    await _firestoreService.studySessions
        .doc(session.id)
        .set(_sessionToMap(session));
  }
}
