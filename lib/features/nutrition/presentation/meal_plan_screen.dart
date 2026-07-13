import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/widgets/loading_overlay.dart';
import '../../../core/widgets/error_view.dart';
import 'meal_plan_provider.dart';

class MealPlanScreen extends ConsumerWidget {
  const MealPlanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final planAsync = ref.watch(todaysMealPlanProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Plan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(todaysMealPlanProvider),
          ),
        ],
      ),
      body: planAsync.when(
        loading: () => const LoadingOverlay(),
        error: (e, _) => ErrorView(
          message: 'Could not load meal plan.',
          onRetry: () => ref.invalidate(todaysMealPlanProvider),
        ),
        data: (plan) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (plan.isStatic)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'Subscribe to unlock AI-generated meal plans tailored to your goal.',
                  ),
                ),
              ),
            if (plan.generatedAt != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  'Generated on ${plan.generatedAt!.toLocal().toString().split(' ')[0]}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            Text('Total: ${plan.totalCalories} kcal',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            ...plan.meals.map((meal) => Card(
                  child: ListTile(
                    title: Text(meal.name),
                    subtitle: Text(
                        '${meal.calories} kcal · P${meal.protein.toStringAsFixed(0)}g C${meal.carbs.toStringAsFixed(0)}g F${meal.fat.toStringAsFixed(0)}g'),
                    leading: const Icon(Icons.restaurant),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
