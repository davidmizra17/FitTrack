import 'package:freezed_annotation/freezed_annotation.dart';

part 'routine.freezed.dart';
part 'routine.g.dart';

@freezed
class RoutineExercise with _$RoutineExercise {
  const factory RoutineExercise({
    required String exerciseId,
    required int defaultSets,
    int? defaultReps,
    double? defaultWeight,
    int? restSeconds,
  }) = _RoutineExercise;

  factory RoutineExercise.fromJson(Map<String, dynamic> json) =>
      _$RoutineExerciseFromJson(json);
}

@freezed
class Routine with _$Routine {
  const factory Routine({
    required String id,
    required String name,
    required List<RoutineExercise> exercises,
    required DateTime createdAt,
    String? notes,
    @Default(false) bool publishedToCommunity,
  }) = _Routine;

  factory Routine.fromJson(Map<String, dynamic> json) =>
      _$RoutineFromJson(json);
}
