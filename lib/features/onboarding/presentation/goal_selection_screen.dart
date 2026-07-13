import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../domain/fitness_goal.dart';
import '../../../router/app_routes.dart';

class GoalSelectionScreen extends StatefulWidget {
  const GoalSelectionScreen({super.key});

  @override
  State<GoalSelectionScreen> createState() => _GoalSelectionScreenState();
}

class _GoalSelectionScreenState extends State<GoalSelectionScreen> {
  FitnessGoal? _selected;

  static const _goals = [
    (goal: FitnessGoal.loseWeight, label: 'Lose Weight', icon: Icons.trending_down),
    (goal: FitnessGoal.gainMuscle, label: 'Gain Muscle', icon: Icons.fitness_center),
    (goal: FitnessGoal.improveEndurance, label: 'Improve Endurance', icon: Icons.directions_run),
    (goal: FitnessGoal.stayActive, label: 'Stay Active', icon: Icons.self_improvement),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 32),
              Text("What's your goal?", style: Theme.of(context).textTheme.displayMedium),
              const SizedBox(height: 8),
              Text("We'll personalize your experience.", style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 40),
              ..._goals.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _GoalCard(
                      label: item.label,
                      icon: item.icon,
                      selected: _selected == item.goal,
                      onTap: () => setState(() => _selected = item.goal),
                    ),
                  )),
              const Spacer(),
              FilledButton(
                onPressed: _selected == null
                    ? null
                    : () => context.go(AppRoutes.onboardingProfile, extra: _selected),
                child: const Text('Continue'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  const _GoalCard({required this.label, required this.icon, required this.selected, required this.onTap});

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? color.primary.withOpacity(0.15) : color.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? color.primary : color.outline.withOpacity(0.3),
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: selected ? color.primary : color.onSurface),
            const SizedBox(width: 16),
            Text(label, style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
      ),
    );
  }
}
