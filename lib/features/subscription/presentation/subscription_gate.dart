import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/widgets/loading_overlay.dart';
import 'subscription_provider.dart';
import 'paywall_screen.dart';

class SubscriptionGate extends ConsumerWidget {
  const SubscriptionGate({
    super.key,
    required this.child,
    this.fallback,
  });

  final Widget child;
  final Widget? fallback;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(subscriptionNotifierProvider);
    return status.when(
      loading: () => const LoadingOverlay(),
      error: (_, __) => fallback ?? const PaywallScreen(),
      data: (s) => s.isActive ? child : (fallback ?? const PaywallScreen()),
    );
  }
}
