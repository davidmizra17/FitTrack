import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/body_metric.dart';
import '../../../core/constants/firestore_paths.dart';
import '../../../core/extensions/datetime_ext.dart';

class ProgressRepository {
  ProgressRepository(this._firestore);

  final FirebaseFirestore _firestore;

  Stream<List<BodyMetric>> watchBodyMetrics(String uid) {
    return _firestore
        .collection(FirestorePaths.bodyMetrics(uid))
        .orderBy(FieldPath.documentId, descending: true)
        .limit(90)
        .snapshots()
        .map((s) => s.docs
            .map((d) => BodyMetric.fromJson({...d.data(), 'date': d.id}))
            .toList());
  }

  Future<void> logBodyMetric(String uid, BodyMetric metric) async {
    await _firestore
        .doc(FirestorePaths.bodyMetric(uid, metric.date))
        .set(metric.toJson());
  }

  Future<BodyMetric?> getLatestBodyMetric(String uid) async {
    final snap = await _firestore
        .collection(FirestorePaths.bodyMetrics(uid))
        .orderBy(FieldPath.documentId, descending: true)
        .limit(1)
        .get();
    if (snap.docs.isEmpty) return null;
    final d = snap.docs.first;
    return BodyMetric.fromJson({...d.data(), 'date': d.id});
  }
}
