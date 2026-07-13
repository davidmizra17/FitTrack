import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/loading_overlay.dart';
import '../../../../core/widgets/error_view.dart';
import '../../domain/exercise.dart';
import 'exercise_library_provider.dart';
import 'widgets/exercise_card.dart';

class ExerciseLibraryScreen extends ConsumerStatefulWidget {
  const ExerciseLibraryScreen({super.key});

  @override
  ConsumerState<ExerciseLibraryScreen> createState() =>
      _ExerciseLibraryScreenState();
}

class _ExerciseLibraryScreenState
    extends ConsumerState<ExerciseLibraryScreen> {
  MuscleGroup? _filterMuscle;
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final exercisesAsync = ref.watch(exerciseLibraryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise Library'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search exercises...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _search = v.toLowerCase()),
            ),
          ),
        ),
      ),
      body: exercisesAsync.when(
        loading: () => const LoadingOverlay(),
        error: (e, _) => ErrorView(message: e.toString()),
        data: (exercises) {
          final filtered = exercises.where((e) {
            final matchSearch = _search.isEmpty ||
                e.name.toLowerCase().contains(_search);
            final matchMuscle =
                _filterMuscle == null || e.primaryMuscle == _filterMuscle;
            return matchSearch && matchMuscle;
          }).toList();

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: filtered.length,
            itemBuilder: (_, i) => ExerciseCard(exercise: filtered[i]),
          );
        },
      ),
    );
  }
}
