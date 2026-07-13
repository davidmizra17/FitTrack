import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/widgets/loading_overlay.dart';
import '../../../core/widgets/error_view.dart';
import 'progress_provider.dart';

class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metricsAsync = ref.watch(bodyMetricsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: metricsAsync.when(
        loading: () => const LoadingOverlay(),
        error: (e, _) => ErrorView(message: e.toString()),
        data: (metrics) => metrics.isEmpty
            ? const Center(child: Text('Log body metrics to see your progress.'))
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: metrics.length,
                itemBuilder: (_, i) {
                  final m = metrics[i];
                  return ListTile(
                    title: Text(m.date),
                    subtitle: Text(
                      [
                        if (m.weightKg != null) '${m.weightKg} kg',
                        if (m.bodyFatPercent != null) '${m.bodyFatPercent}% body fat',
                      ].join(' · '),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showLogDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showLogDialog(BuildContext context, WidgetRef ref) {
    // TODO: implement body metric logging dialog
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Body metric logging — coming soon')),
    );
  }
}
