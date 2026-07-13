import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/nutrition_repository.dart';
import '../domain/meal_plan.dart';
import '../../auth/presentation/auth_provider.dart';
import '../../onboarding/presentation/onboarding_provider.dart';
import '../../subscription/presentation/subscription_provider.dart';

part 'meal_plan_provider.g.dart';

@Riverpod(keepAlive: true)
NutritionRepository nutritionRepository(NutritionRepositoryRef ref) {
  return NutritionRepository(
    FirebaseFirestore.instance,
    FirebaseFunctions.instance,
  );
}

@riverpod
Future<MealPlan> todaysMealPlan(TodaysMealPlanRef ref) async {
  final uid = ref.watch(authStateProvider).valueOrNull?.uid ?? '';
  final profile = await ref.watch(userProfileProvider(uid).future);
  final isSubscribed =
      ref.watch(subscriptionNotifierProvider).valueOrNull?.isActive ?? false;

  if (profile == null) throw StateError('No profile found for $uid');

  return ref.read(nutritionRepositoryProvider).getMealPlan(
        uid: uid,
        date: DateTime.now(),
        goal: profile.goal,
        calorieTarget: profile.dailyCalorieTarget,
        isSubscribed: isSubscribed,
      );
}
