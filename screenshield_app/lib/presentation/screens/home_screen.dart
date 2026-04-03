import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants.dart';
import '../providers/app_provider.dart';
import '../widgets/daily_progress_ring.dart';
import '../widgets/streak_badge.dart';
import 'focus_screen.dart';
import 'deep_focus_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final stats = provider.stats;

        return CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero text (from Stitch design)
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Silence\n',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                  height: 0.9,
                                  letterSpacing: -2,
                                ),
                          ),
                          TextSpan(
                            text: 'The Noise.',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                  color: AppColors.primaryContainer,
                                  height: 0.9,
                                  letterSpacing: -2,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Your digital sanctuary is active. Choose your focus or set a new boundary.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.onSurfaceVariant,
                            height: 1.5,
                          ),
                    ),
                  ],
                ),
              ),
            ),

            // Daily progress and streak
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: DailyProgressRing(
                        progress: stats.dailyGoalProgress,
                        achievedMinutes: stats.totalMinutesToday,
                        goalMinutes: provider.dailyGoalMinutes,
                        size: 140,
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          StreakBadge(
                            streakDays: stats.currentStreak,
                          ),
                          const SizedBox(height: 16),
                          _StatRow(
                            label: 'SESSIONS TODAY',
                            value: '${stats.sessionsToday}',
                          ),
                          const SizedBox(height: 8),
                          _StatRow(
                            label: 'THIS WEEK',
                            value: stats.formattedWeekTime,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Start Focus Button
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: _StartFocusButton(
                  onTap: () => _showDurationPicker(context, provider, false),
                ),
              ),
            ),

            // Deep Focus Button (premium)
            if (provider.isPremium)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                  child: _DeepFocusButton(
                    onTap: () => _showDurationPicker(context, provider, true),
                  ),
                ),
              ),

            // Quick presets
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'QUICK START',
                      style:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.primary,
                                letterSpacing: 3,
                              ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: AppConstants.sessionPresets.map((minutes) {
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: _PresetChip(
                              minutes: minutes,
                              onTap: () {
                                provider.startFocusSession(minutes: minutes);
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const FocusScreen(),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),

            // Active schedules
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'YOUR SCHEDULED BLOCKS',
                      style:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.primary,
                                letterSpacing: 3,
                              ),
                    ),
                    const SizedBox(height: 16),
                    if (provider.schedules.isEmpty)
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Text(
                            'No schedules yet.\nGo to the Schedule tab to add one.',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                  color: AppColors.onSurfaceVariant,
                                  height: 1.5,
                                ),
                          ),
                        ),
                      )
                    else
                      ...provider.schedules.take(3).map((s) {
                        final isActive = s.isCurrentlyActive;
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppColors.surfaceContainerHigh
                                : AppColors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(16),
                            border: isActive
                                ? Border.all(
                                    color: AppColors.primaryContainer
                                        .withAlpha(51),
                                  )
                                : null,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (isActive) ...[
                                    Row(
                                      children: [
                                        Container(
                                          width: 6,
                                          height: 6,
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color:
                                                AppColors.primaryContainer,
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          'ACTIVE NOW',
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelSmall
                                              ?.copyWith(
                                                color: AppColors
                                                    .primaryContainer,
                                                fontSize: 9,
                                                letterSpacing: 3,
                                              ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                  ],
                                  Text(
                                    s.name,
                                    style: const TextStyle(
                                      fontFamily: 'Manrope',
                                      fontWeight: FontWeight.w700,
                                      fontSize: 18,
                                    ),
                                  ),
                                  Text(
                                    s.timeRangeText,
                                    style: TextStyle(
                                      fontFamily: 'Manrope',
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.primaryContainer
                                          .withAlpha(204),
                                    ),
                                  ),
                                ],
                              ),
                              const Icon(
                                Icons.chevron_right,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ],
                          ),
                        );
                      }),
                  ],
                ),
              ),
            ),

            // Bottom padding
            const SliverToBoxAdapter(
              child: SizedBox(height: 120),
            ),
          ],
        );
      },
    );
  }

  void _showDurationPicker(
      BuildContext context, AppProvider provider, bool deepFocus) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surfaceContainer,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return _DurationPicker(
          defaultMinutes: provider.defaultSessionMinutes,
          onSelect: (minutes) {
            Navigator.pop(ctx);
            provider.startFocusSession(
                minutes: minutes, deepFocus: deepFocus);
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => deepFocus
                    ? const DeepFocusScreen()
                    : const FocusScreen(),
              ),
            );
          },
        );
      },
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;

  const _StatRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                letterSpacing: 1.5,
              ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: AppColors.onSurface,
          ),
        ),
      ],
    );
  }
}

class _StartFocusButton extends StatelessWidget {
  final VoidCallback onTap;

  const _StartFocusButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          gradient: AppColors.emberGradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.emberShadow,
              blurRadius: 48,
              offset: const Offset(0, 24),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.play_arrow_rounded,
                color: AppColors.background, size: 28),
            const SizedBox(width: 8),
            Text(
              'START FOCUS',
              style: TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w800,
                fontSize: 14,
                letterSpacing: 3,
                color: AppColors.background,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DeepFocusButton extends StatelessWidget {
  final VoidCallback onTap;

  const _DeepFocusButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primaryContainer.withAlpha(51),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline,
                color: AppColors.primaryContainer, size: 20),
            const SizedBox(width: 8),
            Text(
              'DEEP FOCUS MODE',
              style: TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w800,
                fontSize: 12,
                letterSpacing: 3,
                color: AppColors.primaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DurationPicker extends StatelessWidget {
  final int defaultMinutes;
  final void Function(int) onSelect;

  const _DurationPicker({
    required this.defaultMinutes,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'SELECT DURATION',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppColors.primary,
                    letterSpacing: 3,
                  ),
            ),
            const SizedBox(height: 24),
            Row(
              children: AppConstants.sessionPresets.map((m) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: GestureDetector(
                      onTap: () => onSelect(m),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(
                          color: m == defaultMinutes
                              ? AppColors.primaryContainer
                              : AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '$m',
                              style: TextStyle(
                                fontFamily: 'Manrope',
                                fontWeight: FontWeight.w800,
                                fontSize: 24,
                                color: m == defaultMinutes
                                    ? AppColors.onPrimary
                                    : AppColors.onSurface,
                              ),
                            ),
                            Text(
                              'min',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
                                color: m == defaultMinutes
                                    ? AppColors.onPrimary.withAlpha(178)
                                    : AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            // Custom duration
            GestureDetector(
              onTap: () => _showCustomDuration(context),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.outlineVariant.withAlpha(76),
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    'CUSTOM DURATION',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showCustomDuration(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainer,
          title: const Text('Custom Duration'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'Minutes (1-480)',
              suffixText: 'min',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final minutes = int.tryParse(controller.text);
                if (minutes != null && minutes > 0 && minutes <= 480) {
                  Navigator.pop(ctx);
                  onSelect(minutes);
                }
              },
              child: const Text('START'),
            ),
          ],
        );
      },
    );
  }
}

class _PresetChip extends StatelessWidget {
  final int minutes;
  final VoidCallback onTap;

  const _PresetChip({required this.minutes, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Text(
            '${minutes}m',
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontWeight: FontWeight.w700,
              fontSize: 14,
              color: AppColors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
