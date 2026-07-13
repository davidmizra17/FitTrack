import 'package:freezed_annotation/freezed_annotation.dart';
import 'fitness_goal.dart';

part 'user_profile.freezed.dart';
part 'user_profile.g.dart';

@freezed
class UserProfile with _$UserProfile {
  const factory UserProfile({
    required String uid,
    required String displayName,
    required FitnessGoal goal,
    required FitnessExperienceLevel experienceLevel,
    required int dailyCalorieTarget,
    double? weightKg,
    double? heightCm,
    int? ageYears,
    @Default(false) bool onboardingComplete,
  }) = _UserProfile;

  factory UserProfile.fromJson(Map<String, dynamic> json) =>
      _$UserProfileFromJson(json);
}
