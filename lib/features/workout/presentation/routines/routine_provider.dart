import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/routine.dart';
import '../../../auth/presentation/auth_provider.dart';
import '../../../../core/constants/firestore_paths.dart';

part 'routine_provider.g.dart';

@riverpod
Stream<List<Routine>> userRoutines(UserRoutinesRef ref) {
  final uid = ref.watch(authStateProvider).valueOrNull?.uid ?? '';
  if (uid.isEmpty) return const Stream.empty();

  return FirebaseFirestore.instance
      .collection(FirestorePaths.userRoutines(uid))
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((s) => s.docs
          .map((d) => Routine.fromJson({...d.data(), 'id': d.id}))
          .toList());
}
