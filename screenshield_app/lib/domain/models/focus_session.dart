class FocusSession {
  final String id;
  final DateTime startTime;
  final DateTime? endTime;
  final int targetMinutes;
  final bool completed;
  final bool earlyExit;
  final bool deepFocus;

  const FocusSession({
    required this.id,
    required this.startTime,
    this.endTime,
    required this.targetMinutes,
    this.completed = false,
    this.earlyExit = false,
    this.deepFocus = false,
  });

  int get actualMinutes {
    if (endTime == null) return 0;
    return endTime!.difference(startTime).inMinutes;
  }

  bool get isActive => endTime == null;

  FocusSession copyWith({
    String? id,
    DateTime? startTime,
    DateTime? endTime,
    int? targetMinutes,
    bool? completed,
    bool? earlyExit,
    bool? deepFocus,
  }) {
    return FocusSession(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      targetMinutes: targetMinutes ?? this.targetMinutes,
      completed: completed ?? this.completed,
      earlyExit: earlyExit ?? this.earlyExit,
      deepFocus: deepFocus ?? this.deepFocus,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'startTime': startTime.millisecondsSinceEpoch,
      'endTime': endTime?.millisecondsSinceEpoch,
      'targetMinutes': targetMinutes,
      'completed': completed ? 1 : 0,
      'earlyExit': earlyExit ? 1 : 0,
      'deepFocus': deepFocus ? 1 : 0,
    };
  }

  factory FocusSession.fromMap(Map<String, dynamic> map) {
    return FocusSession(
      id: map['id'] as String,
      startTime:
          DateTime.fromMillisecondsSinceEpoch(map['startTime'] as int),
      endTime: map['endTime'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['endTime'] as int)
          : null,
      targetMinutes: map['targetMinutes'] as int,
      completed: (map['completed'] as int) == 1,
      earlyExit: (map['earlyExit'] as int) == 1,
      deepFocus: (map['deepFocus'] as int) == 1,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FocusSession && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
