import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../domain/fitness_goal.dart';
import '../domain/user_profile.dart';
import '../../../core/widgets/app_button.dart';
import '../../../router/app_routes.dart';
import '../../auth/presentation/auth_provider.dart';
import 'onboarding_provider.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key, required this.goal});
  final FitnessGoal goal;

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  final _nameController = TextEditingController();
  FitnessExperienceLevel _level = FitnessExperienceLevel.beginner;
  int _calories = 2000;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final uid = ref.read(authStateProvider).valueOrNull?.uid;
    if (uid == null) return;
    setState(() => _isLoading = true);
    try {
      final profile = UserProfile(
        uid: uid,
        displayName: _nameController.text.trim(),
        goal: widget.goal,
        experienceLevel: _level,
        dailyCalorieTarget: _calories,
        onboardingComplete: true,
      );
      await ref.read(onboardingRepositoryProvider).saveProfile(profile);
      if (mounted) context.go(AppRoutes.home);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Set Up Profile')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Your name'),
              ),
              const SizedBox(height: 24),
              Text('Experience level', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              SegmentedButton<FitnessExperienceLevel>(
                segments: const [
                  ButtonSegment(value: FitnessExperienceLevel.beginner, label: Text('Beginner')),
                  ButtonSegment(value: FitnessExperienceLevel.intermediate, label: Text('Inter.')),
                  ButtonSegment(value: FitnessExperienceLevel.advanced, label: Text('Advanced')),
                ],
                selected: {_level},
                onSelectionChanged: (s) => setState(() => _level = s.first),
              ),
              const SizedBox(height: 24),
              Text('Daily calorie target: $_calories kcal', style: Theme.of(context).textTheme.titleLarge),
              Slider(
                value: _calories.toDouble(),
                min: 1200,
                max: 4000,
                divisions: 56,
                label: '$_calories kcal',
                onChanged: (v) => setState(() => _calories = v.round()),
              ),
              const Spacer(),
              AppButton(label: 'Start Training', onPressed: _save, isLoading: _isLoading),
            ],
          ),
        ),
      ),
    );
  }
}
