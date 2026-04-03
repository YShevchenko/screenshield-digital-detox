import '../../domain/models/focus_session.dart';
import '../../domain/repositories/session_repository.dart';
import '../database/app_database.dart';

class SessionRepositoryImpl implements SessionRepository {
  @override
  Future<void> insertSession(FocusSession session) async {
    final db = await AppDatabase.database;
    await db.insert('focus_sessions', session.toMap());
  }

  @override
  Future<void> updateSession(FocusSession session) async {
    final db = await AppDatabase.database;
    await db.update(
      'focus_sessions',
      session.toMap(),
      where: 'id = ?',
      whereArgs: [session.id],
    );
  }

  @override
  Future<FocusSession?> getSession(String id) async {
    final db = await AppDatabase.database;
    final maps = await db.query(
      'focus_sessions',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return FocusSession.fromMap(maps.first);
  }

  @override
  Future<List<FocusSession>> getAllSessions() async {
    final db = await AppDatabase.database;
    final maps = await db.query(
      'focus_sessions',
      orderBy: 'startTime DESC',
    );
    return maps.map((m) => FocusSession.fromMap(m)).toList();
  }

  @override
  Future<List<FocusSession>> getSessionsForDateRange(
      DateTime start, DateTime end) async {
    final db = await AppDatabase.database;
    final maps = await db.query(
      'focus_sessions',
      where: 'startTime >= ? AND startTime <= ?',
      whereArgs: [
        start.millisecondsSinceEpoch,
        end.millisecondsSinceEpoch,
      ],
      orderBy: 'startTime DESC',
    );
    return maps.map((m) => FocusSession.fromMap(m)).toList();
  }

  @override
  Future<List<FocusSession>> getSessionsForDate(DateTime date) async {
    final start = DateTime(date.year, date.month, date.day);
    final end = start.add(const Duration(days: 1));
    return getSessionsForDateRange(start, end);
  }

  @override
  Future<void> deleteSession(String id) async {
    final db = await AppDatabase.database;
    await db.delete(
      'focus_sessions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
