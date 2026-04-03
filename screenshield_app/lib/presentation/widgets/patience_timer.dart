import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants.dart';

class PatienceTimerWidget extends StatefulWidget {
  final VoidCallback onComplete;
  /// Duration in seconds. Defaults to free tier (30s). Pass
  /// [AppConstants.premiumPatienceWaitSeconds] for premium users.
  final int durationSeconds;

  const PatienceTimerWidget({
    super.key,
    required this.onComplete,
    this.durationSeconds = AppConstants.freePatienceWaitSeconds,
  });

  @override
  State<PatienceTimerWidget> createState() => _PatienceTimerWidgetState();
}

class _PatienceTimerWidgetState extends State<PatienceTimerWidget> {
  late Timer _timer;
  late int _secondsRemaining;
  bool _isComplete = false;

  @override
  void initState() {
    super.initState();
    _secondsRemaining = widget.durationSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        _timer.cancel();
        setState(() {
          _isComplete = true;
        });
        widget.onComplete();
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress =
        1.0 - (_secondsRemaining / widget.durationSeconds);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Large seconds display
          Text(
            '$_secondsRemaining',
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 96,
              fontWeight: FontWeight.w800,
              color: AppColors.onSurface,
              letterSpacing: -4,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _isComplete ? 'Complete' : 'seconds remaining',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: _isComplete
                      ? AppColors.primaryContainer
                      : AppColors.onSurfaceVariant,
                  letterSpacing: 3,
                ),
          ),
          const SizedBox(height: 48),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              height: 8,
              width: double.infinity,
              child: LinearProgressIndicator(
                value: progress,
                backgroundColor: AppColors.surfaceContainerHighest,
                valueColor: const AlwaysStoppedAnimation(
                  AppColors.primaryContainer,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          // Calm message
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.self_improvement,
                  color: AppColors.primary,
                  size: 32,
                ),
                const SizedBox(height: 12),
                Text(
                  'Take a deep breath.\nThis moment of patience protects your focus.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.onSurfaceVariant,
                        height: 1.5,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
