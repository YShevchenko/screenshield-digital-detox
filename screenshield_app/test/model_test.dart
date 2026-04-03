import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:screenshield/domain/models/focus_session.dart';
import 'package:screenshield/domain/models/daily_goal.dart';
import 'package:screenshield/domain/models/schedule_block.dart';
import 'package:screenshield/domain/models/friction_task.dart';

void main() {
  group('FocusSession', () {
    test('serialization roundtrip', () {
      final now = DateTime.now();
      final session = FocusSession(
        id: 'test-id',
        startTime: now,
        endTime: now.add(const Duration(minutes: 25)),
        targetMinutes: 25,
        completed: true,
        earlyExit: false,
        deepFocus: true,
      );

      final map = session.toMap();
      final restored = FocusSession.fromMap(map);

      expect(restored.id, session.id);
      expect(restored.targetMinutes, 25);
      expect(restored.completed, true);
      expect(restored.earlyExit, false);
      expect(restored.deepFocus, true);
    });

    test('actualMinutes calculated correctly', () {
      final now = DateTime.now();
      final session = FocusSession(
        id: 'test',
        startTime: now,
        endTime: now.add(const Duration(minutes: 42)),
        targetMinutes: 45,
      );

      expect(session.actualMinutes, 42);
    });

    test('actualMinutes is 0 when endTime is null', () {
      final session = FocusSession(
        id: 'test',
        startTime: DateTime.now(),
        targetMinutes: 25,
      );

      expect(session.actualMinutes, 0);
    });

    test('isActive when endTime is null', () {
      final session = FocusSession(
        id: 'test',
        startTime: DateTime.now(),
        targetMinutes: 25,
      );

      expect(session.isActive, true);
    });

    test('not active when endTime is set', () {
      final session = FocusSession(
        id: 'test',
        startTime: DateTime.now(),
        endTime: DateTime.now(),
        targetMinutes: 25,
      );

      expect(session.isActive, false);
    });

    test('copyWith preserves fields', () {
      final session = FocusSession(
        id: 'test',
        startTime: DateTime.now(),
        targetMinutes: 25,
        deepFocus: true,
      );

      final copy = session.copyWith(completed: true);
      expect(copy.id, 'test');
      expect(copy.deepFocus, true);
      expect(copy.completed, true);
    });

    test('equality by id', () {
      final a = FocusSession(
        id: 'same',
        startTime: DateTime.now(),
        targetMinutes: 25,
      );
      final b = FocusSession(
        id: 'same',
        startTime: DateTime.now().add(const Duration(hours: 1)),
        targetMinutes: 60,
      );

      expect(a, equals(b));
      expect(a.hashCode, b.hashCode);
    });
  });

  group('DailyGoal', () {
    test('serialization roundtrip', () {
      final goal = DailyGoal(
        date: DateTime(2025, 6, 15),
        targetMinutes: 120,
        achievedMinutes: 90,
      );

      final map = goal.toMap();
      final restored = DailyGoal.fromMap(map);

      expect(restored.date, DateTime(2025, 6, 15));
      expect(restored.targetMinutes, 120);
      expect(restored.achievedMinutes, 90);
    });

    test('progress calculation', () {
      final goal = DailyGoal(
        date: DateTime.now(),
        targetMinutes: 100,
        achievedMinutes: 75,
      );

      expect(goal.progress, 0.75);
    });

    test('progress clamped to 1.0', () {
      final goal = DailyGoal(
        date: DateTime.now(),
        targetMinutes: 100,
        achievedMinutes: 200,
      );

      expect(goal.progress, 1.0);
    });

    test('isAchieved when minutes met', () {
      final goal = DailyGoal(
        date: DateTime.now(),
        targetMinutes: 120,
        achievedMinutes: 120,
      );

      expect(goal.isAchieved, true);
    });

    test('not achieved when below target', () {
      final goal = DailyGoal(
        date: DateTime.now(),
        targetMinutes: 120,
        achievedMinutes: 119,
      );

      expect(goal.isAchieved, false);
    });

    test('dateKey format', () {
      expect(DailyGoal.dateKey(DateTime(2025, 1, 5)), '2025-01-05');
      expect(DailyGoal.dateKey(DateTime(2025, 12, 31)), '2025-12-31');
    });
  });

  group('ScheduleBlock', () {
    test('serialization roundtrip', () {
      final block = ScheduleBlock(
        id: 'sched-1',
        name: 'Work Mode',
        startTime: const TimeOfDay(hour: 9, minute: 0),
        endTime: const TimeOfDay(hour: 17, minute: 30),
        daysOfWeek: [1, 2, 3, 4, 5],
        isActive: true,
      );

      final map = block.toMap();
      final restored = ScheduleBlock.fromMap(map);

      expect(restored.id, 'sched-1');
      expect(restored.name, 'Work Mode');
      expect(restored.startTime.hour, 9);
      expect(restored.endTime.hour, 17);
      expect(restored.endTime.minute, 30);
      expect(restored.daysOfWeek, [1, 2, 3, 4, 5]);
      expect(restored.isActive, true);
    });

    test('timeRangeText format', () {
      final block = ScheduleBlock(
        id: '1',
        name: 'Test',
        startTime: const TimeOfDay(hour: 9, minute: 0),
        endTime: const TimeOfDay(hour: 17, minute: 0),
        daysOfWeek: [1],
      );

      expect(block.timeRangeText, '9:00 AM - 5:00 PM');
    });

    test('overlap detection - same time range same day', () {
      final a = ScheduleBlock(
        id: '1',
        name: 'A',
        startTime: const TimeOfDay(hour: 9, minute: 0),
        endTime: const TimeOfDay(hour: 12, minute: 0),
        daysOfWeek: [1],
      );
      final b = ScheduleBlock(
        id: '2',
        name: 'B',
        startTime: const TimeOfDay(hour: 10, minute: 0),
        endTime: const TimeOfDay(hour: 14, minute: 0),
        daysOfWeek: [1],
      );

      expect(a.overlapsWith(b), true);
    });

    test('no overlap on different days', () {
      final a = ScheduleBlock(
        id: '1',
        name: 'A',
        startTime: const TimeOfDay(hour: 9, minute: 0),
        endTime: const TimeOfDay(hour: 12, minute: 0),
        daysOfWeek: [1],
      );
      final b = ScheduleBlock(
        id: '2',
        name: 'B',
        startTime: const TimeOfDay(hour: 9, minute: 0),
        endTime: const TimeOfDay(hour: 12, minute: 0),
        daysOfWeek: [2],
      );

      expect(a.overlapsWith(b), false);
    });

    test('no overlap when adjacent', () {
      final a = ScheduleBlock(
        id: '1',
        name: 'A',
        startTime: const TimeOfDay(hour: 9, minute: 0),
        endTime: const TimeOfDay(hour: 12, minute: 0),
        daysOfWeek: [1],
      );
      final b = ScheduleBlock(
        id: '2',
        name: 'B',
        startTime: const TimeOfDay(hour: 12, minute: 0),
        endTime: const TimeOfDay(hour: 15, minute: 0),
        daysOfWeek: [1],
      );

      expect(a.overlapsWith(b), false);
    });

    test('equality by id', () {
      final a = ScheduleBlock(
        id: 'same',
        name: 'A',
        startTime: const TimeOfDay(hour: 9, minute: 0),
        endTime: const TimeOfDay(hour: 12, minute: 0),
        daysOfWeek: [1],
      );
      final b = ScheduleBlock(
        id: 'same',
        name: 'B',
        startTime: const TimeOfDay(hour: 14, minute: 0),
        endTime: const TimeOfDay(hour: 17, minute: 0),
        daysOfWeek: [2],
      );

      expect(a, equals(b));
    });
  });

  group('FrictionTask', () {
    test('displayName returns correct names', () {
      expect(
        const FrictionTask(type: FrictionTaskType.math).displayName,
        'Math Challenge',
      );
      expect(
        const FrictionTask(type: FrictionTaskType.typing).displayName,
        'Typing Challenge',
      );
      expect(
        const FrictionTask(type: FrictionTaskType.patience).displayName,
        'Patience Challenge',
      );
    });

    test('copyWith works', () {
      const task = FrictionTask(type: FrictionTaskType.math);
      final completed = task.copyWith(isCompleted: true);

      expect(completed.type, FrictionTaskType.math);
      expect(completed.isCompleted, true);
    });
  });
}
