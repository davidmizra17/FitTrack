import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/firebase_workout_repository.dart';
import '../../data/workout_repository.dart';
import '../../domain/workout_session.dart';
import '../../../auth/presentation/auth_provider.dart';

part 'workout_history_provider.g.dart';

@Riverpod(keepAlive: true)
WorkoutRepository workoutRepository(WorkoutRepositoryRef ref) {
  return FirebaseWorkoutRepository(FirebaseFirestore.instance);
}

@riverpod
Stream<List<WorkoutSession>> recentSessions(RecentSessionsRef ref) {
  final uid = ref.watch(authStateProvider).valueOrNull?.uid ?? '';
  if (uid.isEmpty) return const Stream.empty();
  final now = DateTime.now();
  return ref.watch(workoutRepositoryProvider).watchSessionsByDateRange(
        uid,
        now.subtract(const Duration(days: 90)),
        now,
      );
}
