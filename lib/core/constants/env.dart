// Secrets are injected at build time via --dart-define.
// Claude API key is intentionally absent — it lives in Cloud Functions only.
abstract class Env {
  static const String revenueCatApiKey =
      String.fromEnvironment('REVENUECAT_API_KEY');
  static const String firebaseProjectId =
      String.fromEnvironment('FIREBASE_PROJECT_ID');
}
