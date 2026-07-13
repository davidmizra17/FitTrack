import 'package:purchases_flutter/purchases_flutter.dart';
import '../domain/subscription_status.dart';

class SubscriptionRepository {
  Future<SubscriptionStatus> getStatus() async {
    try {
      final info = await Purchases.getCustomerInfo();
      return _mapToStatus(info);
    } catch (_) {
      return SubscriptionStatus.free();
    }
  }

  Future<bool> isActive(String uid) async {
    final status = await getStatus();
    return status.isActive;
  }

  SubscriptionStatus _mapToStatus(CustomerInfo info) {
    final entitlement = info.entitlements.active['premium'];
    if (entitlement == null) return SubscriptionStatus.free();
    return SubscriptionStatus(
      isActive: true,
      productId: entitlement.productIdentifier,
      expiresAt: entitlement.expirationDate != null
          ? DateTime.tryParse(entitlement.expirationDate!)
          : null,
    );
  }
}
