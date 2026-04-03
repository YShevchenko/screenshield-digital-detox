import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class DailyProgressRing extends StatelessWidget {
  final double progress;
  final int achievedMinutes;
  final int goalMinutes;
  final double size;

  const DailyProgressRing({
    super.key,
    required this.progress,
    required this.achievedMinutes,
    required this.goalMinutes,
    this.size = 160,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _ProgressRingPainter(
              progress: progress,
              bgColor: AppColors.surfaceContainerHighest.withAlpha(76),
              fgColor: AppColors.primaryContainer,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _formatMinutes(achievedMinutes),
                style: TextStyle(
                  fontFamily: 'Manrope',
                  fontWeight: FontWeight.w800,
                  fontSize: size * 0.16,
                  color: AppColors.onSurface,
                ),
              ),
              Text(
                'of ${_formatMinutes(goalMinutes)}',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: size * 0.08,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatMinutes(int minutes) {
    if (minutes < 60) return '${minutes}m';
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (m == 0) return '${h}h';
    return '${h}h ${m}m';
  }
}

class _ProgressRingPainter extends CustomPainter {
  final double progress;
  final Color bgColor;
  final Color fgColor;

  _ProgressRingPainter({
    required this.progress,
    required this.bgColor,
    required this.fgColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 10) / 2;

    final bgPaint = Paint()
      ..color = bgColor
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    final fgPaint = Paint()
      ..color = fgColor
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      2 * pi * progress.clamp(0.0, 1.0),
      false,
      fgPaint,
    );
  }

  @override
  bool shouldRepaint(_ProgressRingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
