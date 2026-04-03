import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/models/schedule_block.dart';

class ScheduleGrid extends StatelessWidget {
  final List<ScheduleBlock> schedules;
  final void Function(ScheduleBlock) onTap;
  final VoidCallback onAdd;
  final bool canAdd;

  const ScheduleGrid({
    super.key,
    required this.schedules,
    required this.onTap,
    required this.onAdd,
    required this.canAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...schedules.map((s) => _ScheduleCard(
              schedule: s,
              onTap: () => onTap(s),
            )),
        if (canAdd) _AddScheduleButton(onTap: onAdd),
      ],
    );
  }
}

class _ScheduleCard extends StatelessWidget {
  final ScheduleBlock schedule;
  final VoidCallback onTap;

  const _ScheduleCard({required this.schedule, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isActive = schedule.isCurrentlyActive;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.surfaceContainerHigh
              : AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isActive
                ? AppColors.primaryContainer.withAlpha(51)
                : AppColors.outlineVariant.withAlpha(25),
          ),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: AppColors.primaryContainer.withAlpha(13),
                    blurRadius: 24,
                  ),
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isActive) ...[
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primaryContainer,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'ACTIVE NOW',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.primaryContainer,
                          letterSpacing: 3,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
            Text(
              schedule.name,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w700,
                fontSize: 22,
                color: AppColors.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              schedule.timeRangeText,
              style: TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: AppColors.primaryContainer.withAlpha(204),
              ),
            ),
            const SizedBox(height: 12),
            // Day chips
            Row(
              children: _buildDayChips(context),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDayChips(BuildContext context) {
    const dayLabels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    return List.generate(7, (i) {
      final dayNumber = i + 1;
      final isSelected = schedule.daysOfWeek.contains(dayNumber);
      return Container(
        width: 28,
        height: 28,
        margin: const EdgeInsets.only(right: 6),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected
              ? AppColors.primaryContainer
              : Colors.transparent,
          border: isSelected
              ? null
              : Border.all(
                  color: AppColors.outlineVariant.withAlpha(76),
                ),
        ),
        child: Center(
          child: Text(
            dayLabels[i],
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: isSelected
                  ? AppColors.onPrimary
                  : AppColors.onSurfaceVariant,
            ),
          ),
        ),
      );
    });
  }
}

class _AddScheduleButton extends StatelessWidget {
  final VoidCallback onTap;

  const _AddScheduleButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.outlineVariant.withAlpha(76),
            style: BorderStyle.solid,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.add_circle_outline,
              color: AppColors.onSurface,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              'ADD NEW SCHEDULE',
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ],
        ),
      ),
    );
  }
}
