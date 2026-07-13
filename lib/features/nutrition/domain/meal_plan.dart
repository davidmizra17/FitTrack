import 'package:freezed_annotation/freezed_annotation.dart';

part 'meal_plan.freezed.dart';
part 'meal_plan.g.dart';

enum MealType { breakfast, lunch, dinner, snack }

@freezed
class MealSuggestion with _$MealSuggestion {
  const factory MealSuggestion({
    required MealType type,
    required String name,
    required int calories,
    required double protein,
    required double carbs,
    required double fat,
    required List<String> ingredients,
  }) = _MealSuggestion;

  factory MealSuggestion.fromJson(Map<String, dynamic> json) =>
      _$MealSuggestionFromJson(json);
}

@freezed
class MealPlan with _$MealPlan {
  const factory MealPlan({
    required int totalCalories,
    required List<MealSuggestion> meals,
    required String date,
    DateTime? generatedAt,
    @Default(false) bool isStatic,
  }) = _MealPlan;

  factory MealPlan.fromJson(Map<String, dynamic> json) =>
      _$MealPlanFromJson(json);
}
