import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/exercise.dart';
import '../domain/exercise_source.dart';
import '../../../core/constants/firestore_paths.dart';

class ExerciseRepository {
  ExerciseRepository(this._firestore);

  final FirebaseFirestore _firestore;

  Stream<List<Exercise>> watchExercises(String uid) {
    final communityStream = _firestore
        .collection(FirestorePaths.communityExercises)
        .where('isApproved', isEqualTo: true)
        .snapshots()
        .map((s) => s.docs.map((d) => Exercise.fromJson({...d.data(), 'id': d.id})).toList());

    final customStream = _firestore
        .collection(FirestorePaths.userExercises(uid))
        .snapshots()
        .map((s) => s.docs.map((d) => Exercise.fromJson({...d.data(), 'id': d.id})).toList());

    // Merge streams — preloaded exercises are bundled as a constant list
    return customStream.asyncMap((custom) async {
      final communitySnap = await _firestore
          .collection(FirestorePaths.communityExercises)
          .where('isApproved', isEqualTo: true)
          .get();
      final community = communitySnap.docs
          .map((d) => Exercise.fromJson({...d.data(), 'id': d.id}))
          .toList();
      return [...preloadedExercises, ...community, ...custom];
    });
  }

  Future<void> createCustomExercise(String uid, Exercise exercise) async {
    await _firestore
        .collection(FirestorePaths.userExercises(uid))
        .doc(exercise.id)
        .set(exercise.toJson());
  }

  Future<void> publishToCommunity(String uid, String exerciseId) async {
    final doc = await _firestore
        .doc(FirestorePaths.userExercise(uid, exerciseId))
        .get();
    if (!doc.exists) return;
    await _firestore
        .collection(FirestorePaths.communityExercises)
        .doc(exerciseId)
        .set({...doc.data()!, 'isApproved': false, 'contributorUid': uid});
  }

  Future<List<Exercise>> getRecommendationsForMuscleGroup(
    MuscleGroup muscleGroup, {
    int limit = 3,
  }) async {
    final snapshot = await _firestore
        .collection(FirestorePaths.communityExercises)
        .where('isApproved', isEqualTo: true)
        .where('primaryMuscle', isEqualTo: muscleGroup.name)
        .orderBy('communityUsageCount', descending: true)
        .limit(limit)
        .get();
    return snapshot.docs
        .map((d) => Exercise.fromJson({...d.data(), 'id': d.id}))
        .toList();
  }

  // Preloaded exercises bundled with the app (populated separately)
  static const List<Exercise> preloadedExercises = [];
}
