import 'package:cloud_firestore/cloud_firestore.dart';
import '../../onboarding/domain/user_profile.dart';
import '../../../core/constants/firestore_paths.dart';

class ProfileRepository {
  ProfileRepository(this._firestore);

  final FirebaseFirestore _firestore;

  Stream<UserProfile?> watchProfile(String uid) {
    return _firestore.doc(FirestorePaths.userDoc(uid)).snapshots().map((doc) {
      final data = doc.data()?['profile'] as Map<String, dynamic>?;
      return data == null ? null : UserProfile.fromJson(data);
    });
  }

  Future<void> updateProfile(UserProfile profile) async {
    await _firestore
        .doc(FirestorePaths.userDoc(profile.uid))
        .set({'profile': profile.toJson()}, SetOptions(merge: true));
  }
}
