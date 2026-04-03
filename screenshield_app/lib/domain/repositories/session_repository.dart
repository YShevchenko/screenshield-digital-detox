import '../models/focus_session.dart';

abstract class SessionRepository {
  Future<void> insertSession(FocusSession session);
  Future<void> updateSession(FocusSession session);
  Future<FocusSession?> getSession(String id);
  Future<List<FocusSession>> getAllSessions();
  Future<List<FocusSession>> getSessionsForDateRange(
      DateTime start, DateTime end);
  Future<List<FocusSession>> getSessionsForDate(DateTime date);
  Future<void> deleteSession(String id);
}
