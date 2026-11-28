
import 'dart:async';

import 'package:flutter/foundation.dart';

import 'package:studymate/data/models/study_session.dart';
import 'package:studymate/features/timer/study_statistics_view_model.dart';

enum TimerMode {
  focus,
  shortBreak,
  longBreak,
}

class TimerViewModel extends ChangeNotifier {
  TimerViewModel(this._statisticsViewModel);

  final StudyStatisticsViewModel _statisticsViewModel;

  TimerMode _mode = TimerMode.focus;
  Timer? _timer;

  int _remainingSeconds = 25 * 60;
  int _elapsedFocusSeconds = 0;

  bool _isRunning = false;
  int _completedFocusSessions = 0;

  DateTime? _sessionStartedAt;

  TimerMode get mode => _mode;
  int get remainingSeconds => _remainingSeconds;
  bool get isRunning => _isRunning;
  int get completedFocusSessions => _completedFocusSessions;

  int get totalSeconds {
    switch (_mode) {
      case TimerMode.focus:
        return 25 * 60;
      case TimerMode.shortBreak:
        return 5 * 60;
      case TimerMode.longBreak:
        return 15 * 60;
    }
  }

  String get formattedTime {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void startTimer() {
    if (_isRunning) return;

    if (_mode == TimerMode.focus && _sessionStartedAt == null) {
      _sessionStartedAt = DateTime.now();
    }

    _isRunning = true;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        _remainingSeconds--;

        if (_mode == TimerMode.focus) {
          _elapsedFocusSeconds++;
        }

        notifyListeners();
      } else {
        _finishTimer();
      }
    });

    notifyListeners();
  }

  void pauseTimer() {
    _timer?.cancel();
    _isRunning = false;
    notifyListeners();
  }

  Future<void> stopTimer() async {
    _timer?.cancel();
    _isRunning = false;

    if (_mode == TimerMode.focus) {
      await _saveFocusSession(isCompleted: false);
    }

    _resetCurrentTimer();
    notifyListeners();
  }

  void resetTimer() {
    _timer?.cancel();
    _isRunning = false;

    _sessionStartedAt = null;
    _elapsedFocusSeconds = 0;
    _remainingSeconds = totalSeconds;

    notifyListeners();
  }

  Future<void> changeMode(TimerMode mode) async {
    _timer?.cancel();
    _isRunning = false;

    if (_mode == TimerMode.focus) {
      await _saveFocusSession(isCompleted: false);
    }

    _mode = mode;
    _sessionStartedAt = null;
    _elapsedFocusSeconds = 0;
    _remainingSeconds = totalSeconds;

    notifyListeners();
  }

  Future<void> _finishTimer() async {
    _timer?.cancel();
    _isRunning = false;

    if (_mode == TimerMode.focus) {
      _completedFocusSessions++;
      await _saveFocusSession(isCompleted: true);
    }

    _sessionStartedAt = null;
    _elapsedFocusSeconds = 0;
    _remainingSeconds = totalSeconds;

    notifyListeners();
  }

  Future<void> _saveFocusSession({
    required bool isCompleted,
  }) async {
    if (_sessionStartedAt == null || _elapsedFocusSeconds <= 0) {
      return;
    }

    final session = StudySession(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      startedAt: _sessionStartedAt!,
      durationSeconds: _elapsedFocusSeconds,
      isCompleted: isCompleted,
    );

    await _statisticsViewModel.addSession(session);

    _sessionStartedAt = null;
    _elapsedFocusSeconds = 0;
  }

  void _resetCurrentTimer() {
    _sessionStartedAt = null;
    _elapsedFocusSeconds = 0;
    _remainingSeconds = totalSeconds;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
