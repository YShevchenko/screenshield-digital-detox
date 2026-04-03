import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/models/focus_stats.dart';

class WeeklyChart extends StatelessWidget {
  final List<DailyFocusSummary> data;
  final int goalMinutes;

  const WeeklyChart({
    super.key,
    required this.data,
    required this.goalMinutes,
  });

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return const SizedBox.shrink();
    }

    final maxValue = data
        .map((d) => d.totalMinutes.toDouble())
        .reduce((a, b) => a > b ? a : b);
    final maxY = (maxValue > goalMinutes ? maxValue : goalMinutes.toDouble()) *
        1.2;

    return SizedBox(
      height: 200,
      child: BarChart(
        BarChartData(
          maxY: maxY > 0 ? maxY : 120,
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                  final index = value.toInt();
                  if (index < 0 || index >= days.length) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      days[index],
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  );
                },
              ),
            ),
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          extraLinesData: ExtraLinesData(
            horizontalLines: [
              HorizontalLine(
                y: goalMinutes.toDouble(),
                color: AppColors.primary.withAlpha(76),
                strokeWidth: 1,
                dashArray: [5, 5],
              ),
            ],
          ),
          barGroups: List.generate(data.length, (i) {
            final d = data[i];
            final isToday = _isToday(d.date);
            return BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: d.totalMinutes.toDouble(),
                  color: d.goalMet
                      ? AppColors.primaryContainer
                      : isToday
                          ? AppColors.primary
                          : AppColors.surfaceContainerHighest,
                  width: 28,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(8),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }
}
