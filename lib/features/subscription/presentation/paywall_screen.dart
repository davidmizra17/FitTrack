import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import '../../../core/widgets/app_button.dart';
import 'subscription_provider.dart';

class PaywallScreen extends ConsumerStatefulWidget {
  const PaywallScreen({super.key});

  @override
  ConsumerState<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends ConsumerState<PaywallScreen> {
  bool _isLoading = false;
  String? _error;

  Future<void> _purchase() async {
    setState(() { _isLoading = true; _error = null; });
    try {
      final offerings = await Purchases.getOfferings();
      final pkg = offerings.current?.monthly;
      if (pkg == null) throw Exception('No offering available');
      await Purchases.purchasePackage(pkg);
      await ref.read(subscriptionNotifierProvider.notifier).refresh();
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _restore() async {
    setState(() { _isLoading = true; _error = null; });
    try {
      await Purchases.restorePurchases();
      await ref.read(subscriptionNotifierProvider.notifier).refresh();
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.star, size: 64),
              const SizedBox(height: 24),
              Text('FitTrack Pro',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displayMedium),
              const SizedBox(height: 16),
              const Text(
                'Unlock AI-generated meal plans tailored to your fitness goal.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              AppButton(
                label: 'Subscribe Monthly',
                onPressed: _purchase,
                isLoading: _isLoading,
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: _isLoading ? null : _restore,
                child: const Text('Restore Purchases'),
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
