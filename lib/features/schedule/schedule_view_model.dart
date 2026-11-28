
import 'package:flutter/foundation.dart';
import 'package:studymate/data/models/schedule_item.dart';
import 'package:studymate/data/repositories/schedule_repository.dart';

class ScheduleViewModel extends ChangeNotifier {
  ScheduleViewModel(this._repository) {
    loadSchedules();
  }

  final ScheduleRepository _repository;

  List<ScheduleItem> _schedules = [];
  String _selectedDay = 'Monday';
  bool _isLoading = false;
  String? _errorMessage;

  final List<String> days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
  ];

  List<ScheduleItem> get schedules => List.unmodifiable(_schedules);
  String get selectedDay => _selectedDay;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<ScheduleItem> get filteredSchedules {
    final result = _schedules
        .where((schedule) => schedule.day == _selectedDay)
        .toList();

    result.sort(
      (a, b) => a.startTime.compareTo(b.startTime),
    );

    return result;
  }

  Future<void> loadSchedules() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _schedules = await _repository.getAllSchedules();
    } catch (e) {
      _errorMessage = 'Failed to load schedules.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectDay(String day) {
    _selectedDay = day;
    notifyListeners();
  }

  Future<void> addSchedule(ScheduleItem schedule) async {
  try {
    await _repository.addSchedule(schedule);
    await loadSchedules();
    _errorMessage = null;
  } catch (e, stackTrace) {
    _errorMessage = 'Failed to add schedule.';
    debugPrint('ADD SCHEDULE ERROR: $e');
    debugPrintStack(stackTrace: stackTrace);
    notifyListeners();
    rethrow;
  }
}

  Future<void> updateSchedule(ScheduleItem schedule) async {
    try {
      await _repository.updateSchedule(schedule);
      await loadSchedules();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to update schedule.';
      notifyListeners();
      rethrow;
    }
  }

  Future<void> deleteSchedule(String id) async {
    try {
      await _repository.deleteSchedule(id);
      await loadSchedules();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Failed to delete schedule.';
      notifyListeners();
      rethrow;
    }
  }
}
