abstract class FirestorePaths {
  // User root
  static String userDoc(String uid) => 'users/$uid';

  // User sub-collections
  static String userExercises(String uid) => 'users/$uid/exercises';
  static String userExercise(String uid, String exerciseId) =>
      'users/$uid/exercises/$exerciseId';

  static String userRoutines(String uid) => 'users/$uid/routines';
  static String userRoutine(String uid, String routineId) =>
      'users/$uid/routines/$routineId';

  static String workoutSessions(String uid) => 'users/$uid/workout_sessions';
  static String workoutSession(String uid, String sessionId) =>
      'users/$uid/workout_sessions/$sessionId';

  static String sessionSets(String uid, String sessionId) =>
      'users/$uid/workout_sessions/$sessionId/sets';

  static String bodyMetrics(String uid) => 'users/$uid/body_metrics';
  static String bodyMetric(String uid, String date) =>
      'users/$uid/body_metrics/$date';

  static String mealPlans(String uid) => 'users/$uid/meal_plans';
  static String mealPlan(String uid, String date) =>
      'users/$uid/meal_plans/$date';

  // Global collections
  static const String communityExercises = 'exercises';
  static String communityExercise(String exerciseId) => 'exercises/$exerciseId';

  static const String communityRoutines = 'community_routines';
  static String communityRoutine(String routineId) =>
      'community_routines/$routineId';
}
