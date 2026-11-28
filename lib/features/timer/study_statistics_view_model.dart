
import 'package:flutter/foundation.dart';
import 'package:studymate/data/models/study_session.dart';
import 'package:studymate/data/repositories/study_session_repository.dart';

class StudyStatisticsViewModel extends ChangeNotifier {
  StudyStatisticsViewModel(this._repository) {
    loadSessions();
  }

  final StudySessionRepository _repository;

  List<StudySession> _sessions = [];

  List<StudySession> get sessions => List.unmodifiable(_sessions);

  Future<void> loadSessions() async {
    try {
      _sessions = await _repository.getAllSessions();
      notifyListeners();
    } catch (e) {
      debugPrint('Failed to load study sessions: $e');
    }
  }

  Future<void> addSession(StudySession session) async {
    await _repository.addSession(session);
    await loadSessions();
  }

  DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  int get dailyStudySeconds {
    final today = _dateOnly(DateTime.now());

    return _sessions
        .where((session) => _dateOnly(session.startedAt) == today)
        .fold<int>(
          0,
          (total, session) => total + session.durationSeconds,
        );
  }

  int get weeklyStudySeconds {
    final today = _dateOnly(DateTime.now());
    final startOfWeek = today.subtract(
      Duration(days: today.weekday - 1),
    );

    return _sessions
        .where((session) {
          final date = _dateOnly(session.startedAt);
          return !date.isBefore(startOfWeek) &&
              !date.isAfter(today);
        })
        .fold<int>(
          0,
          (total, session) => total + session.durationSeconds,
        );
  }

  int get totalFocusSessions {
    return _sessions
        .where((session) => session.isCompleted)
        .length;
  }

  int get averageStudySeconds {
    final today = _dateOnly(DateTime.now());
    final daysWithStudy = _sessions
        .where((session) => session.durationSeconds > 0)
        .map((session) => _dateOnly(session.startedAt))
        .where((date) => !date.isAfter(today))
        .toSet()
        .length;

    if (daysWithStudy == 0) return 0;

    return totalStudySeconds ~/ daysWithStudy;
  }

  int get totalStudySeconds {
    return _sessions.fold<int>(
      0,
      (total, session) => total + session.durationSeconds,
    );
  }

  List<int> get weeklyDailyStudySeconds {
    final today = _dateOnly(DateTime.now());

    return List.generate(7, (index) {
      final date = today.subtract(Duration(days: 6 - index));

      return _sessions
          .where((session) => _dateOnly(session.startedAt) == date)
          .fold<int>(
            0,
            (total, session) => total + session.durationSeconds,
          );
    });
  }
}
