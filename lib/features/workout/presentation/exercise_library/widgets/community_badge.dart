import 'package:flutter/material.dart';

class CommunityBadge extends StatelessWidget {
  const CommunityBadge({super.key, required this.usageCount});

  final int usageCount;
  static const int _kMinUsageToShow = 10;

  @override
  Widget build(BuildContext context) {
    if (usageCount < _kMinUsageToShow) return const SizedBox.shrink();
    return Chip(
      padding: EdgeInsets.zero,
      label: Text(
        'Popular with experienced users',
        style: Theme.of(context).textTheme.labelSmall,
      ),
      avatar: const Icon(Icons.people_outline, size: 14),
    );
  }
}
