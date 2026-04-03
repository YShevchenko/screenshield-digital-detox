class DailyGoal {
  final DateTime date;
  final int targetMinutes;
  final int achievedMinutes;

  const DailyGoal({
    required this.date,
    required this.targetMinutes,
    this.achievedMinutes = 0,
  });

  double get progress {
    if (targetMinutes == 0) return 0;
    return (achievedMinutes / targetMinutes).clamp(0.0, 1.0);
  }

  bool get isAchieved => achievedMinutes >= targetMinutes;

  DailyGoal copyWith({
    DateTime? date,
    int? targetMinutes,
    int? achievedMinutes,
  }) {
    return DailyGoal(
      date: date ?? this.date,
      targetMinutes: targetMinutes ?? this.targetMinutes,
      achievedMinutes: achievedMinutes ?? this.achievedMinutes,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'date': _dateKey(date),
      'targetMinutes': targetMinutes,
      'achievedMinutes': achievedMinutes,
    };
  }

  factory DailyGoal.fromMap(Map<String, dynamic> map) {
    return DailyGoal(
      date: DateTime.parse(map['date'] as String),
      targetMinutes: map['targetMinutes'] as int,
      achievedMinutes: map['achievedMinutes'] as int,
    );
  }

  static String _dateKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  static String dateKey(DateTime date) => _dateKey(date);
}
