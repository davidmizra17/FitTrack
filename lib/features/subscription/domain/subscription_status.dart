import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_status.freezed.dart';

@freezed
class SubscriptionStatus with _$SubscriptionStatus {
  const factory SubscriptionStatus({
    required bool isActive,
    String? productId,
    DateTime? expiresAt,
    @Default(false) bool isInTrial,
  }) = _SubscriptionStatus;

  factory SubscriptionStatus.free() =>
      const SubscriptionStatus(isActive: false);
}
