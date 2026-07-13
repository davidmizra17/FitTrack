import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/widgets/loading_overlay.dart';
import '../../auth/presentation/auth_provider.dart';
import '../../onboarding/presentation/onboarding_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authUser = ref.watch(authStateProvider).valueOrNull;
    if (authUser == null) return const LoadingOverlay();

    final profileAsync = ref.watch(userProfileProvider(authUser.uid));

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: profileAsync.when(
        loading: () => const LoadingOverlay(),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (profile) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ListTile(
              leading: const Icon(Icons.person),
              title: Text(profile?.displayName ?? authUser.email),
              subtitle: Text(authUser.email),
            ),
            const Divider(),
            if (profile != null) ...[
              ListTile(
                leading: const Icon(Icons.flag),
                title: const Text('Goal'),
                trailing: Text(profile.goal.name),
              ),
              ListTile(
                leading: const Icon(Icons.fitness_center),
                title: const Text('Experience'),
                trailing: Text(profile.experienceLevel.name),
              ),
              ListTile(
                leading: const Icon(Icons.local_fire_department),
                title: const Text('Daily Calories'),
                trailing: Text('${profile.dailyCalorieTarget} kcal'),
              ),
            ],
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Sign Out'),
              onTap: () => ref.read(authRepositoryProvider).signOut(),
            ),
          ],
        ),
      ),
    );
  }
}
