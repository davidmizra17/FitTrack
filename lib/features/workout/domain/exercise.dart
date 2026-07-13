import 'package:freezed_annotation/freezed_annotation.dart';
import 'exercise_source.dart';

part 'exercise.freezed.dart';
part 'exercise.g.dart';

enum MuscleGroup {
  chest, back, shoulders, biceps, triceps, forearms,
  core, quads, hamstrings, glutes, calves, fullBody,
}

@freezed
class Exercise with _$Exercise {
  const factory Exercise({
    required String id,
    required String name,
    required MuscleGroup primaryMuscle,
    required List<MuscleGroup> secondaryMuscles,
    required List<String> equipment,
    required ExerciseSource source,
    String? description,
    String? videoUrl,
    String? contributorUid,
    int? communityUsageCount,
    double? communityRatingAverage,
  }) = _Exercise;

  factory Exercise.fromJson(Map<String, dynamic> json) =>
      _$ExerciseFromJson(json);
}
