import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/app_button.dart';
import '../../data/firebase_workout_repository.dart';
import '../../data/workout_repository.dart';
import '../../../auth/presentation/auth_provider.dart';
import 'active_session_provider.dart';

class ActiveSessionScreen extends ConsumerWidget {
  const ActiveSessionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sessionState = ref.watch(activeSessionNotifierProvider);

    return sessionState.when(
      empty: () => _EmptySession(onStart: () {
        ref.read(activeSessionNotifierProvider.notifier).startSession();
      }),
      inProgress: (sessionId, exercises, startedAt, routineId) => _ActiveSession(
        exercises: exercises,
        startedAt: startedAt,
      ),
      completed: (session) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          context.pop();
        });
        return const SizedBox.shrink();
      },
    );
  }
}

class _EmptySession extends StatelessWidget {
  const _EmptySession({required this.onStart});
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Workout')),
      body: Center(
        child: AppButton(label: 'Start Session', onPressed: onStart),
      ),
    );
  }
}

class _ActiveSession extends ConsumerWidget {
  const _ActiveSession({required this.exercises, required this.startedAt});
  final List<ExerciseLog> exercises;
  final DateTime startedAt;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Active Session'),
        actions: [
          TextButton(
            onPressed: () {
              ref.read(activeSessionNotifierProvider.notifier).discardSession();
              context.pop();
            },
            child: const Text('Discard'),
          ),
        ],
      ),
      body: exercises.isEmpty
          ? const Center(child: Text('Add an exercise to get started.'))
          : ListView.builder(
              itemCount: exercises.length,
              itemBuilder: (_, i) => _ExerciseTile(log: exercises[i]),
            ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton.extended(
            heroTag: 'add_exercise',
            onPressed: () => context.push('/workout/library'),
            icon: const Icon(Icons.add),
            label: const Text('Add Exercise'),
          ),
          const SizedBox(height: 12),
          FloatingActionButton.extended(
            heroTag: 'finish',
            onPressed: () async {
              final uid = ref.read(authStateProvider).valueOrNull?.uid;
              if (uid == null) return;
              final session = ref
                  .read(activeSessionNotifierProvider.notifier)
                  .finishSession(uid);
              if (session != null) {
                final repo = ref.read(workoutRepositoryProvider);
                await repo.createSession(uid, session);
              }
            },
            backgroundColor: Theme.of(context).colorScheme.primary,
            icon: const Icon(Icons.check),
            label: const Text('Finish'),
          ),
        ],
      ),
    );
  }
}

class _ExerciseTile extends StatelessWidget {
  const _ExerciseTile({required this.log});
  final ExerciseLog log;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(log.exerciseName),
      subtitle: Text('${log.sets.length} sets'),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
