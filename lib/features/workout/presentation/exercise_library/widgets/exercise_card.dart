import 'package:flutter/material.dart';
import '../../../domain/exercise.dart';
import '../../../domain/exercise_source.dart';
import 'community_badge.dart';

class ExerciseCard extends StatelessWidget {
  const ExerciseCard({super.key, required this.exercise, this.onTap});

  final Exercise exercise;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(exercise.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(exercise.primaryMuscle.name),
            if (exercise.source == ExerciseSource.community &&
                exercise.communityUsageCount != null)
              CommunityBadge(usageCount: exercise.communityUsageCount!),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
