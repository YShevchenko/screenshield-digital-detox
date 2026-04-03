import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';

/// Shown when the app needs Usage Access permission before blocking can work.
class UsagePermissionScreen extends StatelessWidget {
  final VoidCallback onGranted;

  const UsagePermissionScreen({super.key, required this.onGranted});

  static const _channel = MethodChannel('usage_stats');

  Future<void> _openSettings(BuildContext context) async {
    await _channel.invokeMethod('openPermissionSettings');
  }

  static Future<bool> hasPermission() async {
    try {
      const channel = MethodChannel('usage_stats');
      final result = await channel.invokeMethod<bool>('hasPermission');
      return result ?? false;
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  gradient: AppColors.emberGradient,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.shield_outlined,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'One Permission\nNeeded',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      height: 0.9,
                      letterSpacing: -2,
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                'USAGE ACCESS',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.primary,
                      letterSpacing: 3,
                    ),
              ),
              const SizedBox(height: 24),
              Text(
                'ScreenShield needs Usage Access to detect which app is in the foreground. '
                'This is the only way to block apps on Android — without it, blocking cannot work.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.onSurfaceVariant,
                      height: 1.6,
                    ),
              ),
              const SizedBox(height: 16),
              Text(
                'Your data never leaves the device. ScreenShield has no backend.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.onSurfaceVariant.withAlpha(180),
                      height: 1.5,
                    ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: GestureDetector(
                  onTap: () => _openSettings(context),
                  child: Container(
                    height: 64,
                    decoration: BoxDecoration(
                      gradient: AppColors.emberGradient,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'GRANT ACCESS',
                          style: TextStyle(
                            fontFamily: 'Manrope',
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            letterSpacing: 3,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: onGranted,
                  child: Text(
                    'Already granted — continue',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
