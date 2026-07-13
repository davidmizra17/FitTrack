import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/subscription_repository.dart';
import '../domain/subscription_status.dart';

part 'subscription_provider.g.dart';

@Riverpod(keepAlive: true)
class SubscriptionNotifier extends _$SubscriptionNotifier {
  @override
  Future<SubscriptionStatus> build() async {
    return SubscriptionRepository().getStatus();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => SubscriptionRepository().getStatus());
  }
}
