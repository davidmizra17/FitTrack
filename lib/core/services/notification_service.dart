// Stub for push notifications — wire up firebase_messaging post-MVP.
abstract class NotificationService {
  Future<void> initialize();
  Future<String?> getToken();
  Future<void> requestPermission();
}

class NoOpNotificationService implements NotificationService {
  @override
  Future<void> initialize() async {}

  @override
  Future<String?> getToken() async => null;

  @override
  Future<void> requestPermission() async {}
}
