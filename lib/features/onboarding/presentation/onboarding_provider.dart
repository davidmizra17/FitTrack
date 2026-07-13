import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/onboarding_repository.dart';
import '../domain/user_profile.dart';

part 'onboarding_provider.g.dart';

@Riverpod(keepAlive: true)
OnboardingRepository onboardingRepository(OnboardingRepositoryRef ref) {
  return OnboardingRepository(FirebaseFirestore.instance);
}

@riverpod
Future<UserProfile?> userProfile(UserProfileRef ref, String uid) {
  return ref.watch(onboardingRepositoryProvider).getProfile(uid);
}
