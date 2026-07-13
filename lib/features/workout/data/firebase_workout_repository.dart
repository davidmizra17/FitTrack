import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import 'workout_repository.dart';
import '../domain/workout_session.dart';
import '../../../core/constants/firestore_paths.dart';

class FirebaseWorkoutRepository implements WorkoutRepository {
  FirebaseWorkoutRepository(this._firestore);

  final FirebaseFirestore _firestore;
  static const _uuid = Uuid();

  @override
  Stream<List<WorkoutSession>> watchSessionsByDateRange(
      String uid, DateTime from, DateTime to) {
    return _firestore
        .collection(FirestorePaths.workoutSessions(uid))
        .where('startedAt', isGreaterThanOrEqualTo: from.toIso8601String())
        .where('startedAt', isLessThanOrEqualTo: to.toIso8601String())
        .orderBy('startedAt', descending: true)
        .snapshots()
        .map((s) => s.docs
            .map((d) => WorkoutSession.fromJson({...d.data(), 'id': d.id}))
            .toList());
  }

  @override
  Future<WorkoutSession> createSession(String uid, WorkoutSession session) async {
    final id = session.id.isEmpty ? _uuid.v4() : session.id;
    final withId = session.copyWith(id: id, uid: uid);
    await _firestore
        .doc(FirestorePaths.workoutSession(uid, id))
        .set(withId.toJson());
    return withId;
  }

  @override
  Future<void> updateSession(String uid, WorkoutSession session) async {
    await _firestore
        .doc(FirestorePaths.workoutSession(uid, session.id))
        .update(session.toJson());
  }

  @override
  Future<void> deleteSession(String uid, String sessionId) async {
    await _firestore
        .doc(FirestorePaths.workoutSession(uid, sessionId))
        .delete();
  }

  @override
  Stream<Map<String, double>> watchPersonalRecords(String uid) {
    return _firestore
        .collection(FirestorePaths.workoutSessions(uid))
        .snapshots()
        .map((snap) {
      final records = <String, double>{};
      for (final doc in snap.docs) {
        final session = WorkoutSession.fromJson({...doc.data(), 'id': doc.id});
        for (final log in session.exercises) {
          for (final setData in log.sets) {
            final weight = (setData['weightKg'] as num?)?.toDouble() ?? 0;
            final current = records[log.exerciseId] ?? 0;
            if (weight > current) records[log.exerciseId] = weight;
          }
        }
      }
      return records;
    });
  }
}
