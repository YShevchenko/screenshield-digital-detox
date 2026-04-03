import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../providers/app_provider.dart';
import '../widgets/weekly_chart.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final stats = provider.stats;

        if (stats.totalMinutesAllTime == 0) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(48),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.query_stats,
                    size: 64,
                    color: AppColors.surfaceContainerHighest,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No data yet.\nStart your first focus session!',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.onSurfaceVariant,
                          height: 1.5,
                        ),
                  ),
                ],
              ),
            ),
          );
        }

        return CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Text(
                  'Your Focus\nJourney',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        height: 0.9,
                        letterSpacing: -2,
                      ),
                ),
              ),
            ),

            // Streak & Today
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        icon: Icons.local_fire_department,
                        label: 'CURRENT STREAK',
                        value: '${stats.currentStreak}',
                        unit: stats.currentStreak == 1 ? 'day' : 'days',
                        highlight: stats.currentStreak > 0,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        icon: Icons.emoji_events,
                        label: 'BEST STREAK',
                        value: '${stats.bestStreak}',
                        unit: stats.bestStreak == 1 ? 'day' : 'days',
                        highlight: false,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Time stats
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        icon: Icons.today,
                        label: 'TODAY',
                        value: stats.formattedTodayTime,
                        unit: '',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        icon: Icons.date_range,
                        label: 'THIS WEEK',
                        value: stats.formattedWeekTime,
                        unit: '',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
                child: Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        icon: Icons.calendar_month,
                        label: 'THIS MONTH',
                        value: stats.formattedMonthTime,
                        unit: '',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        icon: Icons.all_inclusive,
                        label: 'ALL TIME',
                        value: stats.formattedAllTime,
                        unit: '',
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Weekly chart (premium)
            if (provider.isPremium && stats.weeklyData.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'WEEKLY OVERVIEW',
                        style:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: AppColors.primary,
                                  letterSpacing: 3,
                                ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: WeeklyChart(
                          data: stats.weeklyData,
                          goalMinutes: provider.dailyGoalMinutes,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            // Sessions count
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _SessionCount(
                        label: 'Today',
                        count: stats.sessionsToday,
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: AppColors.outlineVariant.withAlpha(25),
                      ),
                      _SessionCount(
                        label: 'Week',
                        count: stats.sessionsWeek,
                      ),
                      Container(
                        width: 1,
                        height: 40,
                        color: AppColors.outlineVariant.withAlpha(25),
                      ),
                      _SessionCount(
                        label: 'Month',
                        count: stats.sessionsMonth,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 120)),
          ],
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String unit;
  final bool highlight;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.unit,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: highlight
            ? Border.all(color: AppColors.primaryContainer.withAlpha(51))
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 20,
            color: highlight
                ? AppColors.primaryContainer
                : AppColors.onSurfaceVariant,
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  letterSpacing: 2,
                ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w800,
                  fontSize: 24,
                  color: AppColors.onSurface,
                ),
              ),
              if (unit.isNotEmpty) ...[
                const SizedBox(width: 4),
                Text(
                  unit,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _SessionCount extends StatelessWidget {
  final String label;
  final int count;

  const _SessionCount({required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$count',
          style: const TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w800,
            fontSize: 20,
            color: AppColors.onSurface,
          ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }
}
