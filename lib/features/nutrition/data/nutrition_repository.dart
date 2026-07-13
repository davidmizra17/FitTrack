import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import '../domain/meal_plan.dart';
import '../../../core/constants/firestore_paths.dart';
import '../../../core/extensions/datetime_ext.dart';
import '../../onboarding/domain/fitness_goal.dart';

class NutritionRepository {
  NutritionRepository(this._firestore, this._functions);

  final FirebaseFirestore _firestore;
  final FirebaseFunctions _functions;

  Future<MealPlan> getMealPlan({
    required String uid,
    required DateTime date,
    required FitnessGoal goal,
    required int calorieTarget,
    required bool isSubscribed,
  }) async {
    final dateKey = date.toFirestoreDate();

    // 1. Check cache
    final cached = await _getCachedPlan(uid, dateKey);
    if (cached != null) return cached;

    // 2. Unsubscribed → static template
    if (!isSubscribed) return _staticTemplate(goal, dateKey);

    // 3. Try AI generation via Cloud Function
    try {
      return await _generateViaCF(uid, dateKey, goal, calorieTarget);
    } catch (_) {
      return _staticTemplate(goal, dateKey);
    }
  }

  Future<MealPlan?> _getCachedPlan(String uid, String dateKey) async {
    final doc = await _firestore
        .doc(FirestorePaths.mealPlan(uid, dateKey))
        .get();
    if (!doc.exists) return null;
    return MealPlan.fromJson({...doc.data()!, 'date': dateKey});
  }

  Future<MealPlan> _generateViaCF(
      String uid, String dateKey, FitnessGoal goal, int calorieTarget) async {
    final callable = _functions.httpsCallable('generateMealPlan');
    final result = await callable.call({
      'goal': goal.name,
      'calorieTarget': calorieTarget,
      'date': dateKey,
    });
    final data = Map<String, dynamic>.from(result.data as Map);
    return MealPlan.fromJson({...data, 'date': dateKey});
  }

  MealPlan _staticTemplate(FitnessGoal goal, String dateKey) {
    return MealPlan(
      totalCalories: goal == FitnessGoal.loseWeight ? 1600 : 2200,
      meals: const [],
      date: dateKey,
      isStatic: true,
    );
  }
}
