import '../models/focus_session.dart';
import '../models/focus_stats.dart';

class StatsService {
  /// Calculate stats from a list of sessions.
  FocusStats calculateStats({
    required List<FocusSession> sessions,
    required int dailyGoalMinutes,
  }) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final weekStart = today.subtract(Duration(days: today.weekday - 1));
    final monthStart = DateTime(now.year, now.month, 1);

    int todayMinutes = 0;
    int weekMinutes = 0;
    int monthMinutes = 0;
    int allTimeMinutes = 0;
    int todaySessions = 0;
    int weekSessions = 0;
    int monthSessions = 0;

    for (final session in sessions) {
      final mins = session.actualMinutes;
      allTimeMinutes += mins;

      final sessionDate = DateTime(
        session.startTime.year,
        session.startTime.month,
        session.startTime.day,
      );

      if (sessionDate == today) {
        todayMinutes += mins;
        todaySessions++;
      }
      if (!sessionDate.isBefore(weekStart)) {
        weekMinutes += mins;
        weekSessions++;
      }
      if (!sessionDate.isBefore(monthStart)) {
        monthMinutes += mins;
        monthSessions++;
      }
    }

    final weeklyData = _buildWeeklyData(sessions, weekStart, dailyGoalMinutes);
    final streak = _calculateStreak(sessions, dailyGoalMinutes);
    final bestStreak = _calculateBestStreak(sessions, dailyGoalMinutes);

    final goalProgress = dailyGoalMinutes > 0
        ? (todayMinutes / dailyGoalMinutes).clamp(0.0, 1.0)
        : 0.0;

    return FocusStats(
      totalMinutesToday: todayMinutes,
      totalMinutesWeek: weekMinutes,
      totalMinutesMonth: monthMinutes,
      totalMinutesAllTime: allTimeMinutes,
      sessionsToday: todaySessions,
      sessionsWeek: weekSessions,
      sessionsMonth: monthSessions,
      currentStreak: streak,
      bestStreak: bestStreak,
      weeklyData: weeklyData,
      dailyGoalProgress: goalProgress,
    );
  }

  List<DailyFocusSummary> _buildWeeklyData(
    List<FocusSession> sessions,
    DateTime weekStart,
    int dailyGoalMinutes,
  ) {
    final data = <DailyFocusSummary>[];

    for (int i = 0; i < 7; i++) {
      final day = weekStart.add(Duration(days: i));
      final dayDate = DateTime(day.year, day.month, day.day);

      int totalMinutes = 0;
      int count = 0;

      for (final session in sessions) {
        final sessionDate = DateTime(
          session.startTime.year,
          session.startTime.month,
          session.startTime.day,
        );
        if (sessionDate == dayDate) {
          totalMinutes += session.actualMinutes;
          count++;
        }
      }

      data.add(DailyFocusSummary(
        date: dayDate,
        totalMinutes: totalMinutes,
        sessionsCount: count,
        goalMet: totalMinutes >= dailyGoalMinutes,
      ));
    }

    return data;
  }

  int _calculateStreak(
    List<FocusSession> sessions,
    int dailyGoalMinutes,
  ) {
    if (sessions.isEmpty || dailyGoalMinutes <= 0) return 0;

    final dailyTotals = _getDailyTotals(sessions);
    final now = DateTime.now();
    var checkDate = DateTime(now.year, now.month, now.day);
    int streak = 0;

    // Check if today meets the goal (or skip today if not yet met)
    final todayKey = _dateKey(checkDate);
    final todayMinutes = dailyTotals[todayKey] ?? 0;

    if (todayMinutes >= dailyGoalMinutes) {
      streak = 1;
      checkDate = checkDate.subtract(const Duration(days: 1));
    } else {
      // Today doesn't count yet; start checking from yesterday
      checkDate = checkDate.subtract(const Duration(days: 1));
    }

    // Go backwards counting consecutive days
    while (true) {
      final key = _dateKey(checkDate);
      final minutes = dailyTotals[key] ?? 0;
      if (minutes >= dailyGoalMinutes) {
        streak++;
        checkDate = checkDate.subtract(const Duration(days: 1));
      } else {
        break;
      }
    }

    return streak;
  }

  int _calculateBestStreak(
    List<FocusSession> sessions,
    int dailyGoalMinutes,
  ) {
    if (sessions.isEmpty || dailyGoalMinutes <= 0) return 0;

    final dailyTotals = _getDailyTotals(sessions);
    final sortedDates = dailyTotals.keys.toList()..sort();

    int bestStreak = 0;
    int currentStreak = 0;
    DateTime? lastDate;

    for (final dateStr in sortedDates) {
      final date = DateTime.parse(dateStr);
      final minutes = dailyTotals[dateStr] ?? 0;

      if (minutes >= dailyGoalMinutes) {
        if (lastDate != null &&
            date.difference(lastDate).inDays == 1) {
          currentStreak++;
        } else {
          currentStreak = 1;
        }
        if (currentStreak > bestStreak) {
          bestStreak = currentStreak;
        }
        lastDate = date;
      } else {
        currentStreak = 0;
        lastDate = null;
      }
    }

    return bestStreak;
  }

  Map<String, int> _getDailyTotals(List<FocusSession> sessions) {
    final totals = <String, int>{};
    for (final session in sessions) {
      final key = _dateKey(DateTime(
        session.startTime.year,
        session.startTime.month,
        session.startTime.day,
      ));
      totals[key] = (totals[key] ?? 0) + session.actualMinutes;
    }
    return totals;
  }

  String _dateKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
