import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants.dart';
import '../../domain/services/focus_engine.dart';
import '../providers/app_provider.dart';
import '../widgets/focus_timer.dart';
import 'friction_screen.dart';

class DeepFocusScreen extends StatefulWidget {
  const DeepFocusScreen({super.key});

  @override
  State<DeepFocusScreen> createState() => _DeepFocusScreenState();
}

class _DeepFocusScreenState extends State<DeepFocusScreen> {
  Timer? _quoteTimer;

  @override
  void initState() {
    super.initState();
    WakelockPlus.enable();
    _quoteTimer = Timer.periodic(
      const Duration(seconds: AppConstants.quoteRotationSeconds),
      (_) {
        if (mounted) {
          context.read<AppProvider>().rotateQuote();
        }
      },
    );
  }

  @override
  void dispose() {
    WakelockPlus.disable();
    _quoteTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final engine = provider.engine;

        if (engine.state == FocusState.completed) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _showCompletionDialog(context, provider);
          });
        }

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) {
              _onExitAttempt(context, provider);
            }
          },
          child: Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Column(
                children: [
                  // Header with lock icon
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.lock,
                              size: 16,
                              color: AppColors.primaryContainer,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'DEEP FOCUS',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: AppColors.primaryContainer,
                                    letterSpacing: 3,
                                  ),
                            ),
                          ],
                        ),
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

                  const Spacer(flex: 2),

                  // Timer
                  FocusTimerWidget(
                    formattedTime: engine.formattedTime,
                    progress: engine.progress,
                    size: 280,
                  ),
                  const SizedBox(height: 24),

                  // Deep focus message
                  Text(
                    'OBSIDIAN LOCK ENGAGED',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.primaryContainer,
                          letterSpacing: 4,
                        ),
                  ),
                  const SizedBox(height: 24),

                  // Quote
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      '"${provider.currentQuote.text}"',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Manrope',
                        fontSize: 15,
                        color: AppColors.onSurfaceVariant,
                        height: 1.5,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),

                  const Spacer(flex: 3),

                  // Exit hint
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: GestureDetector(
                      onTap: () => _onExitAttempt(context, provider),
                      child: Column(
                        children: [
                          Text(
                            'BYPASS',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 3,
                              color: AppColors.onSurface.withAlpha(51),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 1,
                            width: 24,
                            color: AppColors.outlineVariant.withAlpha(25),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _onExitAttempt(BuildContext context, AppProvider provider) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FrictionScreen(
          isDeepFocus: true,
          isPremium: true,
          onComplete: () {
            Navigator.of(context).pop(); // Pop friction
            provider.endSessionEarly();
            _showExitDialog(context, provider);
          },
        ),
      ),
    );
  }

  void _showCompletionDialog(BuildContext context, AppProvider provider) {
    final session = provider.engine.getCompletedSession();
    final minutes = session?.actualMinutes ?? 0;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainer,
          title: const Text('Deep Focus Complete!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.shield, color: AppColors.primaryContainer, size: 64),
              const SizedBox(height: 16),
              Text(
                'Incredible discipline!',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'You focused for $minutes minutes in Deep Focus mode',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                provider.completeCurrentSession();
                Navigator.pop(ctx);
                Navigator.pop(context);
              },
              child: const Text('DONE'),
            ),
          ],
        );
      },
    );
  }

  void _showExitDialog(BuildContext context, AppProvider provider) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainer,
          title: const Text('Deep Focus Ended'),
          content: const Text(
            'You completed all 3 bypass challenges. The session has ended early.',
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                provider.completeCurrentSession();
                Navigator.pop(ctx);
                Navigator.pop(context);
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
