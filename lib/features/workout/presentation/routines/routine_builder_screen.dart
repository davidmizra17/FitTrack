import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/constants/firestore_paths.dart';
import '../../domain/routine.dart';
import '../../../auth/presentation/auth_provider.dart';

class RoutineBuilderScreen extends ConsumerStatefulWidget {
  const RoutineBuilderScreen({super.key});

  @override
  ConsumerState<RoutineBuilderScreen> createState() =>
      _RoutineBuilderScreenState();
}

class _RoutineBuilderScreenState extends ConsumerState<RoutineBuilderScreen> {
  final _nameController = TextEditingController();
  final _exercises = <RoutineExercise>[];
  bool _isSaving = false;
  static const _uuid = Uuid();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_nameController.text.trim().isEmpty) return;
    final uid = ref.read(authStateProvider).valueOrNull?.uid;
    if (uid == null) return;

    setState(() => _isSaving = true);
    try {
      final routine = Routine(
        id: _uuid.v4(),
        name: _nameController.text.trim(),
        exercises: _exercises,
        createdAt: DateTime.now(),
      );
      await FirebaseFirestore.instance
          .doc(FirestorePaths.userRoutine(uid, routine.id))
          .set(routine.toJson());
      if (mounted) Navigator.of(context).pop();
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Build Routine')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Routine name'),
            ),
            const SizedBox(height: 24),
            Text('Exercises (${_exercises.length})',
                style: Theme.of(context).textTheme.titleLarge),
            const Spacer(),
            AppButton(label: 'Save Routine', onPressed: _save, isLoading: _isSaving),
          ],
        ),
      ),
    );
  }
}
