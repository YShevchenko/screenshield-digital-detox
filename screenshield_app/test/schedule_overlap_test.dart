import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:screenshield/domain/models/schedule_block.dart';

void main() {
  group('Schedule Overlap Detection', () {
    test('overlapping blocks on same day', () {
      final a = ScheduleBlock(
        id: '1',
        name: 'Morning',
        startTime: const TimeOfDay(hour: 8, minute: 0),
        endTime: const TimeOfDay(hour: 12, minute: 0),
        daysOfWeek: [1, 2, 3],
      );
      final b = ScheduleBlock(
        id: '2',
        name: 'Late Morning',
        startTime: const TimeOfDay(hour: 11, minute: 0),
        endTime: const TimeOfDay(hour: 14, minute: 0),
        daysOfWeek: [2, 3, 4],
      );

      expect(a.overlapsWith(b), true);
    });

    test('non-overlapping blocks on same day', () {
      final a = ScheduleBlock(
        id: '1',
        name: 'Morning',
        startTime: const TimeOfDay(hour: 8, minute: 0),
        endTime: const TimeOfDay(hour: 10, minute: 0),
        daysOfWeek: [1],
      );
      final b = ScheduleBlock(
        id: '2',
        name: 'Afternoon',
        startTime: const TimeOfDay(hour: 14, minute: 0),
        endTime: const TimeOfDay(hour: 17, minute: 0),
        daysOfWeek: [1],
      );

      expect(a.overlapsWith(b), false);
    });

    test('completely contained block', () {
      final outer = ScheduleBlock(
        id: '1',
        name: 'Full Day',
        startTime: const TimeOfDay(hour: 8, minute: 0),
        endTime: const TimeOfDay(hour: 18, minute: 0),
        daysOfWeek: [1],
      );
      final inner = ScheduleBlock(
        id: '2',
        name: 'Lunch',
        startTime: const TimeOfDay(hour: 12, minute: 0),
        endTime: const TimeOfDay(hour: 13, minute: 0),
        daysOfWeek: [1],
      );

      expect(outer.overlapsWith(inner), true);
      expect(inner.overlapsWith(outer), true);
    });

    test('different days no overlap', () {
      final a = ScheduleBlock(
        id: '1',
        name: 'Weekend',
        startTime: const TimeOfDay(hour: 10, minute: 0),
        endTime: const TimeOfDay(hour: 16, minute: 0),
        daysOfWeek: [6, 7],
      );
      final b = ScheduleBlock(
        id: '2',
        name: 'Weekday',
        startTime: const TimeOfDay(hour: 10, minute: 0),
        endTime: const TimeOfDay(hour: 16, minute: 0),
        daysOfWeek: [1, 2, 3, 4, 5],
      );

      expect(a.overlapsWith(b), false);
    });

    test('adjacent blocks do not overlap', () {
      final a = ScheduleBlock(
        id: '1',
        name: 'AM',
        startTime: const TimeOfDay(hour: 9, minute: 0),
        endTime: const TimeOfDay(hour: 12, minute: 0),
        daysOfWeek: [1],
      );
      final b = ScheduleBlock(
        id: '2',
        name: 'PM',
        startTime: const TimeOfDay(hour: 12, minute: 0),
        endTime: const TimeOfDay(hour: 17, minute: 0),
        daysOfWeek: [1],
      );

      expect(a.overlapsWith(b), false);
    });

    test('overnight schedule detected as overlap', () {
      final a = ScheduleBlock(
        id: '1',
        name: 'Night',
        startTime: const TimeOfDay(hour: 22, minute: 0),
        endTime: const TimeOfDay(hour: 6, minute: 0),
        daysOfWeek: [1],
      );
      final b = ScheduleBlock(
        id: '2',
        name: 'Morning',
        startTime: const TimeOfDay(hour: 5, minute: 0),
        endTime: const TimeOfDay(hour: 9, minute: 0),
        daysOfWeek: [1],
      );

      // Overnight schedule: conservative overlap detection
      expect(a.overlapsWith(b), true);
    });
  });
}
