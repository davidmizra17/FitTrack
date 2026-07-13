import 'package:freezed_annotation/freezed_annotation.dart';
import 'exercise_source.dart';

part 'workout_session.freezed.dart';
part 'workout_session.g.dart';

@freezed
class ExerciseLog with _$ExerciseLog {
  const factory ExerciseLog({
    required String exerciseId,
    required String exerciseName,
    required ExerciseSource source,
    required List<Map<String, dynamic>> sets,
  }) = _ExerciseLog;

  factory ExerciseLog.fromJson(Map<String, dynamic> json) =>
      _$ExerciseLogFromJson(json);
}

@freezed
class WorkoutSession with _$WorkoutSession {
  const factory WorkoutSession({
    required String id,
    required String uid,
    required List<ExerciseLog> exercises,
    required DateTime startedAt,
    DateTime? completedAt,
    String? notes,
    String? routineId,
  }) = _WorkoutSession;

  factory WorkoutSession.fromJson(Map<String, dynamic> json) =>
      _$WorkoutSessionFromJson(json);
}
