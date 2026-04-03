import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/models/friction_task.dart';
import '../../domain/services/friction_service.dart';

class MathChallengeWidget extends StatefulWidget {
  final int requiredCorrect;
  final VoidCallback onComplete;

  const MathChallengeWidget({
    super.key,
    required this.requiredCorrect,
    required this.onComplete,
  });

  @override
  State<MathChallengeWidget> createState() => _MathChallengeWidgetState();
}

class _MathChallengeWidgetState extends State<MathChallengeWidget> {
  final _frictionService = FrictionService();
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  late MathProblem _currentProblem;
  int _correctCount = 0;
  String? _feedback;
  bool _isCorrect = false;

  @override
  void initState() {
    super.initState();
    _generateNewProblem();
  }

  void _generateNewProblem() {
    _currentProblem = _frictionService.generateMathProblem();
    _controller.clear();
    _feedback = null;
    _isCorrect = false;
    _focusNode.requestFocus();
  }

  void _checkAnswer() {
    final userAnswer = _controller.text.trim();
    if (userAnswer.isEmpty) return;

    final correct =
        _frictionService.validateMathAnswer(_currentProblem, userAnswer);

    setState(() {
      if (correct) {
        _correctCount++;
        _isCorrect = true;
        _feedback = 'Correct!';
        if (_correctCount >= widget.requiredCorrect) {
          widget.onComplete();
          return;
        }
        Future.delayed(const Duration(milliseconds: 800), () {
          if (mounted) {
            setState(() {
              _generateNewProblem();
            });
          }
        });
      } else {
        _isCorrect = false;
        _feedback = 'Incorrect, try again';
        _controller.clear();
        _focusNode.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final remaining = widget.requiredCorrect - _correctCount;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Progress indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(widget.requiredCorrect, (i) {
              return Container(
                width: 12,
                height: 12,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i < _correctCount
                      ? AppColors.primaryContainer
                      : AppColors.surfaceContainerHighest,
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          Text(
            '$remaining remaining',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 40),
          // Problem display
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: AppColors.outlineVariant.withAlpha(25),
              ),
            ),
            child: Text(
              _currentProblem.questionText,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontSize: 36,
                fontWeight: FontWeight.w800,
                color: AppColors.onSurface,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(height: 32),
          // Answer input
          TextField(
            controller: _controller,
            focusNode: _focusNode,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Manrope',
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.onSurface,
            ),
            decoration: InputDecoration(
              hintText: '?',
              hintStyle: TextStyle(
                color: AppColors.onSurface.withAlpha(51),
              ),
            ),
            onSubmitted: (_) => _checkAnswer(),
          ),
          const SizedBox(height: 16),
          // Submit button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _checkAnswer,
              child: const Text('SUBMIT'),
            ),
          ),
          if (_feedback != null) ...[
            const SizedBox(height: 16),
            Text(
              _feedback!,
              style: TextStyle(
                fontFamily: 'Manrope',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: _isCorrect
                    ? AppColors.primaryContainer
                    : AppColors.error,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
