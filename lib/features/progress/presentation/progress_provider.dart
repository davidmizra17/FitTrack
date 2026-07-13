import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/progress_repository.dart';
import '../domain/body_metric.dart';
import '../../auth/presentation/auth_provider.dart';

part 'progress_provider.g.dart';

@Riverpod(keepAlive: true)
ProgressRepository progressRepository(ProgressRepositoryRef ref) {
  return ProgressRepository(FirebaseFirestore.instance);
}

@riverpod
Stream<List<BodyMetric>> bodyMetrics(BodyMetricsRef ref) {
  final uid = ref.watch(authStateProvider).valueOrNull?.uid ?? '';
  if (uid.isEmpty) return const Stream.empty();
  return ref.watch(progressRepositoryProvider).watchBodyMetrics(uid);
}
