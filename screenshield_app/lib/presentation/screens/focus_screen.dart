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

class FocusScreen extends StatefulWidget {
  const FocusScreen({super.key});

  @override
  State<FocusScreen> createState() => _FocusScreenState();
}

class _FocusScreenState extends State<FocusScreen> {
  Timer? _quoteTimer;

  @override
  void initState() {
    super.initState();
    WakelockPlus.enable();
    // Rotate quote every 5 minutes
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

        // Handle session completion
        if (engine.state == FocusState.completed) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _showCompletionDialog(context, provider);
          });
        }

        // Show break screen overlay when on break
        if (engine.state == FocusState.onBreak) {
          return _BreakCountdownScreen(
            engine: engine,
            onEndSession: () {
              provider.endSessionEarly();
              _showEarlyExitDialog(context, provider);
            },
          );
        }

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) {
              // In Strict Mode, back press does nothing (FR-038)
              if (!provider.strictMode) {
                _onBackPressed(context, provider);
              }
            }
          },
          child: Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              child: Column(
                children: [
                  // Minimal top bar
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'FOCUS PATH',
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(letterSpacing: 3),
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

                  // Timer
                  const Spacer(flex: 2),
                  FocusTimerWidget(
                    formattedTime: engine.formattedTime,
                    progress: engine.progress,
                    size: 280,
                  ),
                  const SizedBox(height: 32),

                  // Quote
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Column(
                      children: [
                        Text(
                          '"${provider.currentQuote.text}"',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Manrope',
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: AppColors.onSurfaceVariant,
                            height: 1.5,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '- ${provider.currentQuote.author}',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 12,
                            color: AppColors.onSurfaceVariant.withAlpha(128),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(flex: 3),

                  // "I need my phone" button — hidden in Strict Mode (FR-038)
                  if (!provider.strictMode)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: GestureDetector(
                        onTap: () => _onNeedPhone(context, provider),
                        child: Column(
                          children: [
                            Text(
                              'I NEED MY PHONE',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 3,
                                color: AppColors.onSurface.withAlpha(76),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              height: 1,
                              width: 32,
                              color: AppColors.outlineVariant.withAlpha(51),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.lock,
                            size: 14,
                            color: AppColors.onSurface.withAlpha(51),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'STRICT MODE ACTIVE',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 3,
                              color: AppColors.onSurface.withAlpha(51),
                            ),
                          ),
                        ],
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

  void _onBackPressed(BuildContext context, AppProvider provider) {
    _onNeedPhone(context, provider);
  }

  void _onNeedPhone(BuildContext context, AppProvider provider) {
    // Navigate to friction screen
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FrictionScreen(
          isDeepFocus: false,
          isPremium: provider.isPremium,
          preferredTaskType: provider.preferredFrictionTask,
          onComplete: () {
            Navigator.of(context).pop(); // Pop friction screen
            if (provider.isPremium) {
              _showBreakOrEndDialog(context, provider);
            } else {
              provider.endSessionEarly();
              _showEarlyExitDialog(context, provider);
            }
          },
        ),
      ),
    );
  }

  void _showBreakOrEndDialog(BuildContext context, AppProvider provider) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainer,
          title: const Text('What would you like to do?'),
          content: const Text(
            'You completed the friction task. Take a short break and come back, or end the session.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                provider.endSessionEarly();
                _showEarlyExitDialog(context, provider);
              },
              child: const Text('End Session'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                provider.engine.startTemporaryBreak();
              },
              child: const Text('15-MIN BREAK'),
            ),
          ],
        );
      },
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
          title: const Text('Session Complete!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle,
                color: AppColors.primaryContainer,
                size: 64,
              ),
              const SizedBox(height: 16),
              Text(
                'Great work staying focused!',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 8),
              Text(
                'You focused for $minutes minutes',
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

  void _showEarlyExitDialog(BuildContext context, AppProvider provider) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainer,
          title: const Text('Session Ended'),
          content: const Text(
            'You ended the session early. Try to go longer next time!',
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

class _BreakCountdownScreen extends StatelessWidget {
  final FocusEngine engine;
  final VoidCallback onEndSession;

  const _BreakCountdownScreen({
    required this.engine,
    required this.onEndSession,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'BREAK TIME',
              style: TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w800,
                fontSize: 14,
                color: AppColors.primary,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              engine.formattedBreakTime,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w800,
                fontSize: 72,
                color: AppColors.onSurface,
                letterSpacing: -4,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Session resumes when your break ends.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 48),
            TextButton(
              onPressed: onEndSession,
              child: Text(
                'End Session Instead',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13,
                  color: AppColors.onSurface.withAlpha(100),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
