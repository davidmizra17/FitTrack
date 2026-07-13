// Stub for analytics — wire up Firebase Analytics or similar post-MVP.
abstract class AnalyticsService {
  void logEvent(String name, {Map<String, Object>? parameters});
  void setUserId(String uid);
  void logScreenView(String screenName);
}

class NoOpAnalyticsService implements AnalyticsService {
  @override
  void logEvent(String name, {Map<String, Object>? parameters}) {}

  @override
  void setUserId(String uid) {}

  @override
  void logScreenView(String screenName) {}
}
