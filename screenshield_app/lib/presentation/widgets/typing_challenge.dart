import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/services/friction_service.dart';

class TypingChallengeWidget extends StatefulWidget {
  final VoidCallback onComplete;

  const TypingChallengeWidget({
    super.key,
    required this.onComplete,
  });

  @override
  State<TypingChallengeWidget> createState() => _TypingChallengeWidgetState();
}

class _TypingChallengeWidgetState extends State<TypingChallengeWidget> {
  final _frictionService = FrictionService();
  final _controller = TextEditingController();
  late String _passage;
  double _accuracy = 0.0;

  @override
  void initState() {
    super.initState();
    _passage = _frictionService.getTypingPassage();
    _controller.addListener(_onTypingChanged);
  }

  void _onTypingChanged() {
    setState(() {
      _accuracy =
          _frictionService.calculateTypingAccuracy(_passage, _controller.text);
      if (_frictionService.validateTyping(_passage, _controller.text)) {
        widget.onComplete();
      }
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_onTypingChanged);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Passage to type
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.outlineVariant.withAlpha(25),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Highlight matching characters
                RichText(
                  text: _buildHighlightedText(),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(
                      Icons.auto_stories,
                      size: 14,
                      color: AppColors.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${_passage.split(' ').length} Words of Intent',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Input area
          Text(
            'TRANSCRIPT BOX',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.primary,
                  letterSpacing: 3,
                ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            maxLines: 6,
            style: Theme.of(context).textTheme.bodyMedium,
            decoration: const InputDecoration(
              hintText: 'Type the passage exactly as written above...',
            ),
          ),
          const SizedBox(height: 16),
          // Accuracy indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 14,
                    color: AppColors.error.withAlpha(153),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Precision matters for clarity.',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.error.withAlpha(153),
                    ),
                  ),
                ],
              ),
              Text(
                '${_accuracy.round()}% Match',
                style: TextStyle(
                  fontSize: 11,
                  fontFamily: 'Inter',
                  color: AppColors.onSurface.withAlpha(76),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: _accuracy / 100,
              backgroundColor: AppColors.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation(
                _accuracy >= 100
                    ? AppColors.primaryContainer
                    : AppColors.primary,
              ),
              minHeight: 4,
            ),
          ),
        ],
      ),
    );
  }

  TextSpan _buildHighlightedText() {
    final typed = _controller.text;
    final spans = <TextSpan>[];

    for (int i = 0; i < _passage.length; i++) {
      Color color;
      if (i < typed.length) {
        color = typed[i] == _passage[i]
            ? AppColors.primaryContainer
            : AppColors.error;
      } else {
        color = AppColors.onSurface;
      }
      spans.add(TextSpan(
        text: _passage[i],
        style: TextStyle(
          fontFamily: 'Manrope',
          fontSize: 16,
          height: 1.6,
          color: color,
        ),
      ));
    }

    return TextSpan(children: spans);
  }
}
