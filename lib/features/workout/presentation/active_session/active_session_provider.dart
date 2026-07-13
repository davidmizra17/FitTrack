import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../domain/workout_session.dart';
import '../../domain/exercise_source.dart';

part 'active_session_provider.freezed.dart';
part 'active_session_provider.g.dart';

@freezed
class ActiveSessionState with _$ActiveSessionState {
  const factory ActiveSessionState.empty() = _Empty;
  const factory ActiveSessionState.inProgress({
    required String sessionId,
    required List<ExerciseLog> exercises,
    required DateTime startedAt,
    String? routineId,
  }) = _InProgress;
  const factory ActiveSessionState.completed(WorkoutSession session) = _Completed;
}

@riverpod
class ActiveSessionNotifier extends _$ActiveSessionNotifier {
  static const _cacheKey = 'active_session_cache';

  @override
  ActiveSessionState build() {
    _tryRestoreSession();
    return const ActiveSessionState.empty();
  }

  void startSession({String? routineId}) {
    state = ActiveSessionState.inProgress(
      sessionId: DateTime.now().millisecondsSinceEpoch.toString(),
      exercises: [],
      startedAt: DateTime.now(),
      routineId: routineId,
    );
    _persistLocally();
  }

  void addExercise(String exerciseId, String exerciseName, ExerciseSource source) {
    state.mapOrNull(inProgress: (s) {
      final log = ExerciseLog(
        exerciseId: exerciseId,
        exerciseName: exerciseName,
        source: source,
        sets: [],
      );
      state = s.copyWith(exercises: [...s.exercises, log]);
      _persistLocally();
    });
  }

  void addSet(String exerciseId, Map<String, dynamic> setData) {
    state.mapOrNull(inProgress: (s) {
      final updated = s.exercises.map((log) {
        if (log.exerciseId != exerciseId) return log;
        return log.copyWith(sets: [...log.sets, setData]);
      }).toList();
      state = s.copyWith(exercises: updated);
      _persistLocally();
    });
  }

  WorkoutSession? finishSession(String uid) {
    final inProgress = state.mapOrNull(inProgress: (s) => s);
    if (inProgress == null) return null;

    final session = WorkoutSession(
      id: inProgress.sessionId,
      uid: uid,
      exercises: inProgress.exercises,
      startedAt: inProgress.startedAt,
      completedAt: DateTime.now(),
      routineId: inProgress.routineId,
    );
    state = ActiveSessionState.completed(session);
    _clearLocalCache();
    return session;
  }

  void discardSession() {
    state = const ActiveSessionState.empty();
    _clearLocalCache();
  }

  Future<void> _persistLocally() async {
    final inProgress = state.mapOrNull(inProgress: (s) => s);
    if (inProgress == null) return;
    final prefs = await SharedPreferences.getInstance();
    final json = jsonEncode({
      'sessionId': inProgress.sessionId,
      'startedAt': inProgress.startedAt.toIso8601String(),
      'routineId': inProgress.routineId,
    });
    await prefs.setString(_cacheKey, json);
  }

  Future<void> _tryRestoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cacheKey);
    if (raw == null) return;
    // Minimal restore — user will see "resume?" prompt
    final data = jsonDecode(raw) as Map<String, dynamic>;
    state = ActiveSessionState.inProgress(
      sessionId: data['sessionId'] as String,
      exercises: [],
      startedAt: DateTime.parse(data['startedAt'] as String),
      routineId: data['routineId'] as String?,
    );
  }

  Future<void> _clearLocalCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cacheKey);
  }
}
