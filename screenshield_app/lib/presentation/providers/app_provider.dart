import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants.dart';
import '../../domain/models/focus_session.dart';
import '../../domain/models/focus_stats.dart';
import '../../domain/models/friction_task.dart';
import '../../domain/models/schedule_block.dart';
import '../../domain/repositories/session_repository.dart';
import '../../domain/repositories/schedule_repository.dart';
import '../../domain/services/focus_engine.dart';
import '../../domain/services/stats_service.dart';
import '../../domain/services/quote_service.dart';
import '../../services/blocking_service.dart';
import '../../services/iap_service.dart';

class AppProvider extends ChangeNotifier {
  final SessionRepository sessionRepository;
  final ScheduleRepository scheduleRepository;
  final FocusEngine focusEngine;
  final StatsService statsService;
  final QuoteService quoteService;
  final IapService iapService;

  AppProvider({
    required this.sessionRepository,
    required this.scheduleRepository,
    required this.focusEngine,
    required this.statsService,
    required this.quoteService,
    required this.iapService,
  }) {
    focusEngine.addListener(_onFocusChanged);
    iapService.addListener(_onIapChanged);
  }

  // State
  List<FocusSession> _sessions = [];
  List<ScheduleBlock> _schedules = [];
  FocusStats _stats = const FocusStats();
  int _dailyGoalMinutes = AppConstants.defaultDailyGoalMinutes;
  int _defaultSessionMinutes = AppConstants.defaultSessionMinutes;
  bool _strictMode = false;
  bool _notificationsEnabled = true;
  Quote _currentQuote = const Quote(text: '', author: '');
  /// null = random (default). Only meaningful for premium users (FR-037).
  FrictionTaskType? _preferredFrictionTask;

  /// Tracks whether the blocking service was running during the last tick.
  bool _blockingServiceWasActive = false;
  /// Periodic timer that checks schedule windows and starts/stops blocking.
  Timer? _scheduleTimer;

  // Getters
  List<FocusSession> get sessions => _sessions;
  List<ScheduleBlock> get schedules => _schedules;
  FocusStats get stats => _stats;
  int get dailyGoalMinutes => _dailyGoalMinutes;
  int get defaultSessionMinutes => _defaultSessionMinutes;
  bool get strictMode => _strictMode;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get isPremium => iapService.isPremium;
  Quote get currentQuote => _currentQuote;
  FocusEngine get engine => focusEngine;
  FrictionTaskType? get preferredFrictionTask => _preferredFrictionTask;

  Future<void> initialize() async {
    await quoteService.loadQuotes();
    _currentQuote = quoteService.getRandomQuote();

    final prefs = await SharedPreferences.getInstance();
    _dailyGoalMinutes =
        prefs.getInt(AppConstants.keyDailyGoalMinutes) ??
            AppConstants.defaultDailyGoalMinutes;
    _defaultSessionMinutes =
        prefs.getInt(AppConstants.keyDefaultSession) ??
            AppConstants.defaultSessionMinutes;
    _strictMode = prefs.getBool(AppConstants.keyStrictMode) ?? false;
    _notificationsEnabled =
        prefs.getBool(AppConstants.keyNotificationsEnabled) ?? true;
    final frictionIdx = prefs.getInt(AppConstants.keyPreferredFrictionTask);
    _preferredFrictionTask = frictionIdx != null
        ? FrictionTaskType.values[frictionIdx]
        : null;

    await refreshSessions();
    await refreshSchedules();
    notifyListeners();

    // Start a 30-second ticker to engage/disengage the blocking service
    // whenever a schedule window opens or closes.
    _scheduleTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => _syncBlockingService(),
    );
    // Run immediately on init too.
    _syncBlockingService();
  }

  /// Starts or stops the blocking foreground service based on active schedules.
  void _syncBlockingService() {
    final anyActive = _schedules.any((s) => s.isCurrentlyActive);
    if (anyActive && !_blockingServiceWasActive) {
      BlockingService.start();
      _blockingServiceWasActive = true;
    } else if (!anyActive && _blockingServiceWasActive) {
      BlockingService.stop();
      _blockingServiceWasActive = false;
    }
  }

  Future<void> refreshSessions() async {
    _sessions = await sessionRepository.getAllSessions();
    _recalculateStats();
    notifyListeners();
  }

  Future<void> refreshSchedules() async {
    _schedules = await scheduleRepository.getAllSchedules();
    _syncBlockingService();
    notifyListeners();
  }

  void _recalculateStats() {
    _stats = statsService.calculateStats(
      sessions: _sessions,
      dailyGoalMinutes: _dailyGoalMinutes,
    );
  }

  // Focus session management
  void startFocusSession({required int minutes, bool deepFocus = false}) {
    focusEngine.startSession(targetMinutes: minutes, deepFocus: deepFocus);
  }

  Future<void> completeCurrentSession() async {
    final session = focusEngine.getCompletedSession();
    if (session != null) {
      await sessionRepository.insertSession(session);
      await refreshSessions();
    }
    focusEngine.reset();
  }

  Future<void> endSessionEarly() async {
    final session = focusEngine.endSessionEarly();
    if (session != null) {
      await sessionRepository.insertSession(session);
      await refreshSessions();
    }
  }

  // Schedule management
  Future<void> addSchedule(ScheduleBlock schedule) async {
    await scheduleRepository.insertSchedule(schedule);
    await refreshSchedules();
  }

  Future<void> updateSchedule(ScheduleBlock schedule) async {
    await scheduleRepository.updateSchedule(schedule);
    await refreshSchedules();
  }

  Future<void> deleteSchedule(String id) async {
    await scheduleRepository.deleteSchedule(id);
    await refreshSchedules();
  }

  // Quote rotation
  void rotateQuote() {
    _currentQuote = quoteService.getRandomQuote();
    notifyListeners();
  }

  // Settings
  Future<void> setDailyGoal(int minutes) async {
    _dailyGoalMinutes = minutes;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(AppConstants.keyDailyGoalMinutes, minutes);
    _recalculateStats();
    notifyListeners();
  }

  Future<void> setDefaultSession(int minutes) async {
    _defaultSessionMinutes = minutes;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(AppConstants.keyDefaultSession, minutes);
    notifyListeners();
  }

  Future<void> setStrictMode(bool value) async {
    _strictMode = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyStrictMode, value);
    notifyListeners();
  }

  Future<void> setNotificationsEnabled(bool value) async {
    _notificationsEnabled = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyNotificationsEnabled, value);
    notifyListeners();
  }

  /// Set preferred friction task type for premium users (FR-037).
  /// Pass null to restore random selection.
  Future<void> setPreferredFrictionTask(FrictionTaskType? type) async {
    _preferredFrictionTask = type;
    final prefs = await SharedPreferences.getInstance();
    if (type == null) {
      await prefs.remove(AppConstants.keyPreferredFrictionTask);
    } else {
      await prefs.setInt(
          AppConstants.keyPreferredFrictionTask, type.index);
    }
    notifyListeners();
  }

  void _onFocusChanged() {
    notifyListeners();
  }

  void _onIapChanged() {
    notifyListeners();
  }

  @override
  void dispose() {
    _scheduleTimer?.cancel();
    focusEngine.removeListener(_onFocusChanged);
    iapService.removeListener(_onIapChanged);
    super.dispose();
  }
}
