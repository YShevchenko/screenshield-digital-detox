class FocusStats {
  final int totalMinutesToday;
  final int totalMinutesWeek;
  final int totalMinutesMonth;
  final int totalMinutesAllTime;
  final int sessionsToday;
  final int sessionsWeek;
  final int sessionsMonth;
  final int currentStreak;
  final int bestStreak;
  final List<DailyFocusSummary> weeklyData;
  final double dailyGoalProgress;

  const FocusStats({
    this.totalMinutesToday = 0,
    this.totalMinutesWeek = 0,
    this.totalMinutesMonth = 0,
    this.totalMinutesAllTime = 0,
    this.sessionsToday = 0,
    this.sessionsWeek = 0,
    this.sessionsMonth = 0,
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.weeklyData = const [],
    this.dailyGoalProgress = 0,
  });

  String get formattedTodayTime => _formatMinutes(totalMinutesToday);
  String get formattedWeekTime => _formatMinutes(totalMinutesWeek);
  String get formattedMonthTime => _formatMinutes(totalMinutesMonth);
  String get formattedAllTime => _formatMinutes(totalMinutesAllTime);

  static String _formatMinutes(int minutes) {
    if (minutes < 60) return '${minutes}m';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (m == 0) return '${h}h';
    return '${h}h ${m}m';
  }
}

class DailyFocusSummary {
  final DateTime date;
  final int totalMinutes;
  final int sessionsCount;
  final bool goalMet;

  const DailyFocusSummary({
    required this.date,
    this.totalMinutes = 0,
    this.sessionsCount = 0,
    this.goalMet = false,
  });
}
