import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_overlay.dart';
import '../../../../core/widgets/error_view.dart';
import 'workout_history_provider.dart';

class WorkoutHistoryScreen extends ConsumerWidget {
  const WorkoutHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionsAsync = ref.watch(recentSessionsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Workout History')),
      body: sessionsAsync.when(
        loading: () => const LoadingOverlay(),
        error: (e, _) => ErrorView(message: e.toString()),
        data: (sessions) => sessions.isEmpty
            ? const Center(child: Text('No workouts yet. Start your first session!'))
            : ListView.builder(
                itemCount: sessions.length,
                itemBuilder: (_, i) {
                  final s = sessions[i];
                  return ListTile(
                    title: Text(
                      s.completedAt != null
                          ? 'Workout — ${s.startedAt.toLocal().toString().split(' ')[0]}'
                          : 'In Progress',
                    ),
                    subtitle: Text('${s.exercises.length} exercises'),
                    trailing: const Icon(Icons.chevron_right),
                  );
                },
              ),
      ),
    );
  }
}
