import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/user_profile.dart';
import '../../../core/constants/firestore_paths.dart';

class OnboardingRepository {
  OnboardingRepository(this._firestore);

  final FirebaseFirestore _firestore;

  Future<void> saveProfile(UserProfile profile) async {
    await _firestore
        .doc(FirestorePaths.userDoc(profile.uid))
        .set({'profile': profile.toJson()}, SetOptions(merge: true));
  }

  Future<UserProfile?> getProfile(String uid) async {
    final doc = await _firestore.doc(FirestorePaths.userDoc(uid)).get();
    final data = doc.data()?['profile'] as Map<String, dynamic>?;
    return data == null ? null : UserProfile.fromJson(data);
  }

  Future<bool> isOnboardingComplete(String uid) async {
    final profile = await getProfile(uid);
    return profile?.onboardingComplete ?? false;
  }
}
