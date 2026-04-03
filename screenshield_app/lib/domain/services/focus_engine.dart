import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/focus_session.dart';

enum FocusState { idle, running, paused, completed, earlyExit, onBreak }

class FocusEngine extends ChangeNotifier {
  FocusSession? _currentSession;
  FocusState _state = FocusState.idle;
  Timer? _timer;
  int _remainingSeconds = 0;
  int _breakRemainingSeconds = 0;
  final _uuid = const Uuid();

  static const int breakDurationSeconds = 15 * 60; // 15 minutes

  FocusSession? get currentSession => _currentSession;
  FocusState get state => _state;
  int get remainingSeconds => _remainingSeconds;
  int get breakRemainingSeconds => _breakRemainingSeconds;
  bool get isRunning => _state == FocusState.running;
  bool get isPaused => _state == FocusState.paused;
  bool get isIdle => _state == FocusState.idle;
  bool get isOnBreak => _state == FocusState.onBreak;

  String get formattedBreakTime {
    final minutes = _breakRemainingSeconds ~/ 60;
    final seconds = _breakRemainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  int get elapsedSeconds {
    if (_currentSession == null) return 0;
    return (_currentSession!.targetMinutes * 60) - _remainingSeconds;
  }

  double get progress {
    if (_currentSession == null) return 0;
    final total = _currentSession!.targetMinutes * 60;
    if (total == 0) return 0;
    return (elapsedSeconds / total).clamp(0.0, 1.0);
  }

  String get formattedTime {
    final minutes = _remainingSeconds ~/ 60;
    final seconds = _remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  FocusSession startSession({
    required int targetMinutes,
    bool deepFocus = false,
  }) {
    _timer?.cancel();
    _currentSession = FocusSession(
      id: _uuid.v4(),
      startTime: DateTime.now(),
      targetMinutes: targetMinutes,
      deepFocus: deepFocus,
    );
    _remainingSeconds = targetMinutes * 60;
    _state = FocusState.running;
    _startTimer();
    notifyListeners();
    return _currentSession!;
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_remainingSeconds > 0) {
        _remainingSeconds--;
        notifyListeners();
      } else {
        _completeSession();
      }
    });
  }

  void pauseSession() {
    if (_state != FocusState.running) return;
    _timer?.cancel();
    _state = FocusState.paused;
    notifyListeners();
  }

  void resumeSession() {
    if (_state != FocusState.paused) return;
    _state = FocusState.running;
    _startTimer();
    notifyListeners();
  }

  FocusSession? _completeSession() {
    _timer?.cancel();
    if (_currentSession == null) return null;
    _currentSession = _currentSession!.copyWith(
      endTime: DateTime.now(),
      completed: true,
      earlyExit: false,
    );
    _state = FocusState.completed;
    notifyListeners();
    final session = _currentSession;
    return session;
  }

  FocusSession? endSessionEarly() {
    _timer?.cancel();
    if (_currentSession == null) return null;
    _currentSession = _currentSession!.copyWith(
      endTime: DateTime.now(),
      completed: false,
      earlyExit: true,
    );
    _state = FocusState.earlyExit;
    notifyListeners();
    final session = _currentSession;
    return session;
  }

  FocusSession? getCompletedSession() {
    if (_state == FocusState.completed || _state == FocusState.earlyExit) {
      return _currentSession;
    }
    return null;
  }

  /// Starts a 15-minute temporary break. After the break the session resumes.
  /// Only available for premium users (enforced at call site).
  void startTemporaryBreak() {
    if (_state != FocusState.running && _state != FocusState.paused) return;
    _timer?.cancel();
    _breakRemainingSeconds = breakDurationSeconds;
    _state = FocusState.onBreak;
    _startBreakTimer();
    notifyListeners();
  }

  void _startBreakTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_breakRemainingSeconds > 0) {
        _breakRemainingSeconds--;
        notifyListeners();
      } else {
        _resumeAfterBreak();
      }
    });
  }

  void _resumeAfterBreak() {
    _timer?.cancel();
    _state = FocusState.running;
    _breakRemainingSeconds = 0;
    _startTimer();
    notifyListeners();
  }

  void reset() {
    _timer?.cancel();
    _currentSession = null;
    _state = FocusState.idle;
    _remainingSeconds = 0;
    _breakRemainingSeconds = 0;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
