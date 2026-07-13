import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/loading_overlay.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../router/app_routes.dart';
import 'routine_provider.dart';

class RoutineListScreen extends ConsumerWidget {
  const RoutineListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final routinesAsync = ref.watch(userRoutinesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Routines')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.routineBuilder),
        child: const Icon(Icons.add),
      ),
      body: routinesAsync.when(
        loading: () => const LoadingOverlay(),
        error: (e, _) => ErrorView(message: e.toString()),
        data: (routines) => routines.isEmpty
            ? const Center(child: Text('No routines yet. Create one!'))
            : ListView.builder(
                itemCount: routines.length,
                itemBuilder: (_, i) {
                  final r = routines[i];
                  return ListTile(
                    title: Text(r.name),
                    subtitle: Text('${r.exercises.length} exercises'),
                    trailing: const Icon(Icons.chevron_right),
                  );
                },
              ),
      ),
    );
  }
}
