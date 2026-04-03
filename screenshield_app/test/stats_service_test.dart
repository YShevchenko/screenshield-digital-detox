import 'package:flutter_test/flutter_test.dart';
import 'package:screenshield/domain/models/focus_session.dart';
import 'package:screenshield/domain/services/stats_service.dart';

void main() {
  late StatsService service;

  setUp(() {
    service = StatsService();
  });

  group('StatsService', () {
    test('returns empty stats for no sessions', () {
      final stats = service.calculateStats(
        sessions: [],
        dailyGoalMinutes: 120,
      );

      expect(stats.totalMinutesToday, 0);
      expect(stats.totalMinutesWeek, 0);
      expect(stats.totalMinutesAllTime, 0);
      expect(stats.currentStreak, 0);
      expect(stats.bestStreak, 0);
      expect(stats.sessionsToday, 0);
    });

    test('calculates today minutes correctly', () {
      final now = DateTime.now();
      final sessions = [
        FocusSession(
          id: '1',
          startTime: now.subtract(const Duration(hours: 2)),
          endTime: now.subtract(const Duration(hours: 1)),
          targetMinutes: 60,
          completed: true,
        ),
        FocusSession(
          id: '2',
          startTime: now.subtract(const Duration(minutes: 30)),
          endTime: now,
          targetMinutes: 30,
          completed: true,
        ),
      ];

      final stats = service.calculateStats(
        sessions: sessions,
        dailyGoalMinutes: 120,
      );

      expect(stats.totalMinutesToday, 90);
      expect(stats.sessionsToday, 2);
    });

    test('calculates weekly data with 7 days', () {
      final stats = service.calculateStats(
        sessions: [],
        dailyGoalMinutes: 120,
      );

      expect(stats.weeklyData.length, 7);
    });

    test('dailyGoalProgress is clamped to 1.0', () {
      final now = DateTime.now();
      final sessions = [
        FocusSession(
          id: '1',
          startTime: now.subtract(const Duration(hours: 5)),
          endTime: now,
          targetMinutes: 300,
          completed: true,
        ),
      ];

      final stats = service.calculateStats(
        sessions: sessions,
        dailyGoalMinutes: 120,
      );

      expect(stats.dailyGoalProgress, 1.0);
    });

    test('streak calculation with consecutive days', () {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final sessions = <FocusSession>[];
      // Create sessions for the last 5 days, each with 120+ minutes
      for (int i = 0; i < 5; i++) {
        final day = today.subtract(Duration(days: i));
        sessions.add(FocusSession(
          id: 'day$i',
          startTime: day.add(const Duration(hours: 9)),
          endTime: day.add(const Duration(hours: 11)),
          targetMinutes: 120,
          completed: true,
        ));
      }

      final stats = service.calculateStats(
        sessions: sessions,
        dailyGoalMinutes: 120,
      );

      expect(stats.currentStreak, 5);
    });

    test('streak breaks when a day is missed', () {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final sessions = <FocusSession>[
        // Today
        FocusSession(
          id: '1',
          startTime: today.add(const Duration(hours: 9)),
          endTime: today.add(const Duration(hours: 11)),
          targetMinutes: 120,
          completed: true,
        ),
        // Yesterday
        FocusSession(
          id: '2',
          startTime: today
              .subtract(const Duration(days: 1))
              .add(const Duration(hours: 9)),
          endTime: today
              .subtract(const Duration(days: 1))
              .add(const Duration(hours: 11)),
          targetMinutes: 120,
          completed: true,
        ),
        // Skip day -2, then day -3
        FocusSession(
          id: '3',
          startTime: today
              .subtract(const Duration(days: 3))
              .add(const Duration(hours: 9)),
          endTime: today
              .subtract(const Duration(days: 3))
              .add(const Duration(hours: 11)),
          targetMinutes: 120,
          completed: true,
        ),
      ];

      final stats = service.calculateStats(
        sessions: sessions,
        dailyGoalMinutes: 120,
      );

      // Streak should be 2 (today + yesterday), not 3
      expect(stats.currentStreak, 2);
    });

    test('streak is 0 when goal not met today or yesterday', () {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final sessions = [
        FocusSession(
          id: '1',
          startTime:
              today.subtract(const Duration(days: 3)).add(const Duration(hours: 9)),
          endTime:
              today.subtract(const Duration(days: 3)).add(const Duration(hours: 11)),
          targetMinutes: 120,
          completed: true,
        ),
      ];

      final stats = service.calculateStats(
        sessions: sessions,
        dailyGoalMinutes: 120,
      );

      expect(stats.currentStreak, 0);
    });

    test('best streak tracks historical maximum', () {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final sessions = <FocusSession>[];
      // 10-day streak starting 20 days ago
      for (int i = 20; i > 10; i--) {
        final day = today.subtract(Duration(days: i));
        sessions.add(FocusSession(
          id: 'old$i',
          startTime: day.add(const Duration(hours: 9)),
          endTime: day.add(const Duration(hours: 11)),
          targetMinutes: 120,
          completed: true,
        ));
      }
      // 2-day current streak
      for (int i = 0; i < 2; i++) {
        final day = today.subtract(Duration(days: i));
        sessions.add(FocusSession(
          id: 'new$i',
          startTime: day.add(const Duration(hours: 9)),
          endTime: day.add(const Duration(hours: 11)),
          targetMinutes: 120,
          completed: true,
        ));
      }

      final stats = service.calculateStats(
        sessions: sessions,
        dailyGoalMinutes: 120,
      );

      expect(stats.bestStreak, 10);
      expect(stats.currentStreak, 2);
    });

    test('formattedTodayTime formats correctly', () {
      final now = DateTime.now();
      final sessions = [
        FocusSession(
          id: '1',
          startTime: now.subtract(const Duration(minutes: 75)),
          endTime: now,
          targetMinutes: 75,
          completed: true,
        ),
      ];

      final stats = service.calculateStats(
        sessions: sessions,
        dailyGoalMinutes: 120,
      );

      expect(stats.formattedTodayTime, '1h 15m');
    });

    test('allTime aggregation across dates', () {
      final now = DateTime.now();
      final sessions = [
        FocusSession(
          id: '1',
          startTime: now.subtract(const Duration(days: 30, hours: 1)),
          endTime: now.subtract(const Duration(days: 30)),
          targetMinutes: 60,
          completed: true,
        ),
        FocusSession(
          id: '2',
          startTime: now.subtract(const Duration(hours: 1)),
          endTime: now,
          targetMinutes: 60,
          completed: true,
        ),
      ];

      final stats = service.calculateStats(
        sessions: sessions,
        dailyGoalMinutes: 120,
      );

      expect(stats.totalMinutesAllTime, 120);
    });
  });
}
