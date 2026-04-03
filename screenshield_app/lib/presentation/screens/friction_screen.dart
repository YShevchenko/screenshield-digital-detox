import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants.dart';
import '../../domain/models/friction_task.dart';
import '../widgets/math_challenge.dart';
import '../widgets/typing_challenge.dart';
import '../widgets/patience_timer.dart';

class FrictionScreen extends StatefulWidget {
  final bool isDeepFocus;
  final bool isPremium;
  final VoidCallback onComplete;
  /// Optional preferred task type for premium users (FR-037).
  /// When null and isPremium, falls back to random selection.
  final FrictionTaskType? preferredTaskType;

  const FrictionScreen({
    super.key,
    required this.isDeepFocus,
    required this.isPremium,
    required this.onComplete,
    this.preferredTaskType,
  });

  @override
  State<FrictionScreen> createState() => _FrictionScreenState();
}

class _FrictionScreenState extends State<FrictionScreen> {
  late List<FrictionTaskType> _requiredTasks;
  final Set<FrictionTaskType> _completedTasks = {};
  FrictionTaskType? _currentTask;

  @override
  void initState() {
    super.initState();
    if (widget.isDeepFocus) {
      // Deep focus requires all 3 tasks
      _requiredTasks = FrictionTaskType.values.toList();
    } else if (widget.isPremium) {
      // Premium: use preferred task type if set (FR-037), otherwise random
      final preferred = widget.preferredTaskType;
      _requiredTasks = [
        preferred ?? (FrictionTaskType.values.toList()..shuffle()).first,
      ];
    } else {
      // Free: patience (30-second wait timer) per FR-032
      _requiredTasks = [FrictionTaskType.patience];
    }
    _currentTask = _requiredTasks.first;
  }

  void _onTaskComplete(FrictionTaskType type) {
    setState(() {
      _completedTasks.add(type);
      final remaining =
          _requiredTasks.where((t) => !_completedTasks.contains(t)).toList();
      if (remaining.isEmpty) {
        widget.onComplete();
      } else {
        _currentTask = remaining.first;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.close,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'FOCUS PATH',
                      style:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                letterSpacing: 3,
                              ),
                    ),
                    const Spacer(),
                    const Text(
                      'SCREENSHIELD',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        color: AppColors.onSurface,
                      ),
                    ),
                  ],
                ),
              ),

              // Title area
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Verify Intent',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Friction is the guardian of focus. Complete the task to proceed.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.onSurfaceVariant,
                            height: 1.5,
                          ),
                    ),
                  ],
                ),
              ),

              // Task progress (for deep focus)
              if (widget.isDeepFocus) ...[
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: _requiredTasks.map((t) {
                      final done = _completedTasks.contains(t);
                      final isCurrent = t == _currentTask;
                      return Expanded(
                        child: Container(
                          height: 4,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(
                            color: done
                                ? AppColors.primaryContainer
                                : isCurrent
                                    ? AppColors.primary.withAlpha(128)
                                    : AppColors.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],

              const SizedBox(height: 32),

              // Current task
              Expanded(
                child: SingleChildScrollView(
                  child: _buildCurrentTask(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentTask() {
    switch (_currentTask) {
      case FrictionTaskType.math:
        return MathChallengeWidget(
          requiredCorrect: AppConstants.mathProblemsRequired,
          onComplete: () => _onTaskComplete(FrictionTaskType.math),
        );
      case FrictionTaskType.typing:
        return TypingChallengeWidget(
          onComplete: () => _onTaskComplete(FrictionTaskType.typing),
        );
      case FrictionTaskType.patience:
        return PatienceTimerWidget(
          onComplete: () => _onTaskComplete(FrictionTaskType.patience),
          // Free tier: 30s (FR-032), premium: 60s (FR-037)
          durationSeconds: widget.isPremium
              ? AppConstants.premiumPatienceWaitSeconds
              : AppConstants.freePatienceWaitSeconds,
        );
      case null:
        return const SizedBox.shrink();
    }
  }
}
