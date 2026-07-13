import '../domain/workout_session.dart';

abstract class WorkoutRepository {
  Stream<List<WorkoutSession>> watchSessionsByDateRange(
      String uid, DateTime from, DateTime to);
  Future<WorkoutSession> createSession(String uid, WorkoutSession session);
  Future<void> updateSession(String uid, WorkoutSession session);
  Future<void> deleteSession(String uid, String sessionId);
  Stream<Map<String, double>> watchPersonalRecords(String uid);
}
