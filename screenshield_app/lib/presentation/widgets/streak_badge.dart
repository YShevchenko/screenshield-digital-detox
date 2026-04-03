import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class StreakBadge extends StatelessWidget {
  final int streakDays;
  final bool compact;

  const StreakBadge({
    super.key,
    required this.streakDays,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.local_fire_department,
            color: streakDays > 0
                ? AppColors.primaryContainer
                : AppColors.surfaceContainerHighest,
            size: 20,
          ),
          const SizedBox(width: 4),
          Text(
            '$streakDays',
            style: TextStyle(
              fontFamily: 'Manrope',
              fontWeight: FontWeight.w800,
              fontSize: 16,
              color: streakDays > 0
                  ? AppColors.onSurface
                  : AppColors.onSurfaceVariant,
            ),
          ),
        ],
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: streakDays > 0
              ? AppColors.primaryContainer.withAlpha(51)
              : AppColors.outlineVariant.withAlpha(25),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.local_fire_department,
            color: streakDays > 0
                ? AppColors.primaryContainer
                : AppColors.surfaceContainerHighest,
            size: 28,
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$streakDays',
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w800,
                  fontSize: 24,
                  color: AppColors.onSurface,
                ),
              ),
              Text(
                streakDays == 1 ? 'day streak' : 'day streak',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      letterSpacing: 2,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
