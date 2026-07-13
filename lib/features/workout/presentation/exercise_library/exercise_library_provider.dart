import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/exercise_repository.dart';
import '../../domain/exercise.dart';
import '../../../auth/presentation/auth_provider.dart';

part 'exercise_library_provider.g.dart';

@Riverpod(keepAlive: true)
ExerciseRepository exerciseRepository(ExerciseRepositoryRef ref) {
  return ExerciseRepository(FirebaseFirestore.instance);
}

@riverpod
Stream<List<Exercise>> exerciseLibrary(ExerciseLibraryRef ref) {
  final uid = ref.watch(authStateProvider).valueOrNull?.uid ?? '';
  return ref.watch(exerciseRepositoryProvider).watchExercises(uid);
}
