import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class FocusTimerWidget extends StatelessWidget {
  final String formattedTime;
  final double progress;
  final double size;

  const FocusTimerWidget({
    super.key,
    required this.formattedTime,
    required this.progress,
    this.size = 280,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circle
          CustomPaint(
            size: Size(size, size),
            painter: _TimerPainter(
              progress: progress,
              backgroundColor: AppColors.surfaceContainerHighest.withAlpha(76),
              progressColor: AppColors.primaryContainer,
              strokeWidth: 6,
            ),
          ),
          // Inner glow
          Container(
            width: size * 0.75,
            height: size * 0.75,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryContainer.withAlpha(13),
                  blurRadius: 64,
                  spreadRadius: 20,
                ),
              ],
            ),
          ),
          // Time display
          Text(
            formattedTime,
            style: TextStyle(
              fontFamily: 'Manrope',
              fontSize: size * 0.22,
              fontWeight: FontWeight.w800,
              color: AppColors.onSurface,
              letterSpacing: -2,
            ),
          ),
        ],
      ),
    );
  }
}

class _TimerPainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;
  final double strokeWidth;

  _TimerPainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // Background circle
    final bgPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, bgPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final sweepAngle = 2 * pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_TimerPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
