import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants.dart';
import '../../data/database/app_database.dart';
import '../../domain/models/friction_task.dart';
import '../providers/app_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Text(
                  'Settings',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        height: 0.9,
                        letterSpacing: -2,
                      ),
                ),
              ),
            ),

            // Premium card
            if (!provider.isPremium)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                  child: _PremiumCard(
                    onTap: () => provider.iapService.purchasePremium(),
                  ),
                ),
              ),

            // Focus controls
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'FOCUS CONTROLS',
                      style:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.primary,
                                letterSpacing: 3,
                              ),
                    ),
                    const SizedBox(height: 16),
                    // Strict mode (premium only — FR-038)
                    if (provider.isPremium)
                      _ToggleRow(
                        title: 'Strict Mode',
                        subtitle: 'Disable bypass during focus — no escape until time is up',
                        value: provider.strictMode,
                        onChanged: (v) => provider.setStrictMode(v),
                      )
                    else
                      _LockedRow(
                        title: 'Strict Mode',
                        subtitle: 'Upgrade to lock yourself in — no bypass until session ends',
                      ),
                    const SizedBox(height: 16),
                    // Friction task chooser (premium only — FR-037)
                    if (provider.isPremium)
                      _FrictionTaskChooser(
                        selected: provider.preferredFrictionTask,
                        onChanged: (type) =>
                            provider.setPreferredFrictionTask(type),
                      )
                    else
                      _LockedRow(
                        title: 'Friction Task',
                        subtitle: 'Upgrade to choose Math, Typing, or Wait challenges',
                      ),
                    const SizedBox(height: 16),
                    // Daily goal
                    _SettingRow(
                      title: 'Daily Goal',
                      subtitle: '${provider.dailyGoalMinutes} minutes',
                      icon: Icons.flag,
                      onTap: () => _editDailyGoal(context, provider),
                    ),
                    const SizedBox(height: 16),
                    // Default session
                    _SettingRow(
                      title: 'Default Session',
                      subtitle: '${provider.defaultSessionMinutes} minutes',
                      icon: Icons.timer,
                      onTap: () => _editDefaultSession(context, provider),
                    ),
                  ],
                ),
              ),
            ),

            // General
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'GENERAL',
                      style:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.primary,
                                letterSpacing: 3,
                              ),
                    ),
                    const SizedBox(height: 16),
                    _SettingRow(
                      title: 'Notification Preferences',
                      subtitle: 'Manage alerts & focus reminders',
                      icon: Icons.notifications,
                      onTap: () {},
                    ),
                    const SizedBox(height: 16),
                    _SettingRow(
                      title: 'Help & Support',
                      subtitle: 'Documentation & FAQ',
                      icon: Icons.help,
                      onTap: () {},
                    ),
                    if (provider.isPremium) ...[
                      const SizedBox(height: 16),
                      _SettingRow(
                        title: 'Restore Purchases',
                        subtitle: 'Already purchased Premium?',
                        icon: Icons.restore,
                        onTap: () => provider.iapService.restorePurchases(),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            // Data
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DATA',
                      style:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.primary,
                                letterSpacing: 3,
                              ),
                    ),
                    const SizedBox(height: 16),
                    _SettingRow(
                      title: 'Export Stats',
                      subtitle: 'Save sessions & schedules as JSON',
                      icon: Icons.upload,
                      onTap: () => _exportData(context),
                    ),
                    const SizedBox(height: 16),
                    _SettingRow(
                      title: 'Import Data',
                      subtitle: 'Restore from a previous export',
                      icon: Icons.download,
                      onTap: () => _importData(context, provider),
                    ),
                    const SizedBox(height: 16),
                    _SettingRow(
                      title: 'Delete All Data',
                      subtitle: 'Remove all sessions and schedules',
                      icon: Icons.delete_forever,
                      onTap: () => _deleteAllData(context, provider),
                    ),
                  ],
                ),
              ),
            ),

            // About
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Divider(
                      color: AppColors.outlineVariant.withAlpha(25),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: Column(
                        children: [
                          Text(
                            'SCREENSHIELD',
                            style: const TextStyle(
                              fontFamily: 'Manrope',
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                              color: AppColors.onSurface,
                              letterSpacing: 3,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Version 1.0.1',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Heldig Lab',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.onSurfaceVariant,
                                    ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 120)),
          ],
        );
      },
    );
  }

  Future<void> _exportData(BuildContext context) async {
    try {
      final data = await AppDatabase.exportAllData();
      final jsonString = const JsonEncoder.withIndent('  ').convert(data);
      final dir = await getApplicationDocumentsDirectory();
      final timestamp = DateTime.now()
          .toIso8601String()
          .replaceAll(':', '-')
          .substring(0, 19);
      final file = File('${dir.path}/screenshield_export_$timestamp.json');
      await file.writeAsString(jsonString);
      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'ScreenShield data export',
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Export failed: $e')),
        );
      }
    }
  }

  Future<void> _importData(BuildContext context, AppProvider provider) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceContainer,
        title: const Text('Import Data'),
        content: const Text(
          'This will replace all your current sessions and schedules. Are you sure?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('IMPORT'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );
      if (result == null || result.files.single.path == null) return;
      final file = File(result.files.single.path!);
      final jsonString = await file.readAsString();
      final data = jsonDecode(jsonString) as Map<String, dynamic>;
      await AppDatabase.importAllData(data);
      await provider.refreshSessions();
      await provider.refreshSchedules();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data imported successfully')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Import failed: $e')),
        );
      }
    }
  }

  Future<void> _deleteAllData(BuildContext context, AppProvider provider) async {
    final messenger = ScaffoldMessenger.of(context);

    final firstConfirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceContainer,
        title: const Text('Delete All Data'),
        content: const Text('Delete all sessions and schedules?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('DELETE'),
          ),
        ],
      ),
    );
    if (firstConfirm != true || !context.mounted) return;

    final secondConfirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceContainer,
        title: const Text('Are you sure?'),
        content: const Text('This cannot be undone. Are you sure?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('YES, DELETE ALL'),
          ),
        ],
      ),
    );
    if (secondConfirm != true) return;

    await AppDatabase.deleteAllData();
    await provider.refreshSessions();
    await provider.refreshSchedules();
    messenger.showSnackBar(
      const SnackBar(content: Text('All data deleted')),
    );
  }

  void _editDailyGoal(BuildContext context, AppProvider provider) {
    final controller = TextEditingController(
      text: provider.dailyGoalMinutes.toString(),
    );
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainer,
          title: const Text('Daily Goal'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'Minutes per day',
              suffixText: 'min',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final val = int.tryParse(controller.text);
                if (val != null && val > 0 && val <= 1440) {
                  provider.setDailyGoal(val);
                  Navigator.pop(ctx);
                }
              },
              child: const Text('SAVE'),
            ),
          ],
        );
      },
    );
  }

  void _editDefaultSession(BuildContext context, AppProvider provider) {
    showDialog(
      context: context,
      builder: (ctx) {
        return SimpleDialog(
          backgroundColor: AppColors.surfaceContainer,
          title: const Text('Default Session Length'),
          children: [
            ...AppConstants.sessionPresets.map((m) {
              return SimpleDialogOption(
                onPressed: () {
                  provider.setDefaultSession(m);
                  Navigator.pop(ctx);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    '$m minutes',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontWeight: m == provider.defaultSessionMinutes
                          ? FontWeight.w800
                          : FontWeight.w400,
                      fontSize: 16,
                      color: m == provider.defaultSessionMinutes
                          ? AppColors.primaryContainer
                          : AppColors.onSurface,
                    ),
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}

class _PremiumCard extends StatelessWidget {
  final VoidCallback onTap;

  const _PremiumCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: AppColors.emberGradient,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.emberShadow,
              blurRadius: 48,
              offset: const Offset(0, 24),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PREMIUM ACCESS',
                      style:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.primaryFixed,
                                letterSpacing: 3,
                              ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Upgrade to\nScreenShield Pro',
                      style: TextStyle(
                        fontFamily: 'Manrope',
                        fontWeight: FontWeight.w800,
                        fontSize: 28,
                        color: AppColors.onSurface,
                        height: 1.1,
                      ),
                    ),
                  ],
                ),
                const Icon(
                  Icons.diamond,
                  size: 36,
                  color: AppColors.primaryFixed,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              '\$${AppConstants.premiumPrice.toStringAsFixed(2)} - Unlock all features',
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.primaryFixed.withAlpha(230),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColors.onSurface,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Text(
                    'Unlock All Features',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w700,
                      color: AppColors.onPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Row(
                  children: [
                    Icon(
                      Icons.check_circle,
                      size: 14,
                      color: AppColors.primaryFixed,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'ONE-TIME',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2,
                        color: AppColors.primaryFixed,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.onSurface.withAlpha(153),
                      ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _SettingRow({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.onSurface),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: AppColors.onSurface,
                  ),
                ),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        letterSpacing: 0,
                      ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right,
            color: AppColors.onSurface.withAlpha(51),
          ),
        ],
      ),
    );
  }
}

/// Locked row shown for free-tier premium-only settings.
class _LockedRow extends StatelessWidget {
  final String title;
  final String subtitle;

  const _LockedRow({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.onSurface.withAlpha(128),
                          ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: AppColors.primaryContainer.withAlpha(40),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'PRO',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          fontSize: 9,
                          letterSpacing: 2,
                          color: AppColors.primaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.onSurface.withAlpha(76),
                      ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.lock_outline,
            size: 20,
            color: AppColors.onSurface.withAlpha(51),
          ),
        ],
      ),
    );
  }
}

/// Premium friction task type chooser (FR-037).
class _FrictionTaskChooser extends StatelessWidget {
  final FrictionTaskType? selected;
  final ValueChanged<FrictionTaskType?> onChanged;

  const _FrictionTaskChooser({
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Friction Task',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Choose your bypass challenge',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.onSurface.withAlpha(153),
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _TaskChip(
                label: 'Random',
                icon: Icons.shuffle,
                selected: selected == null,
                onTap: () => onChanged(null),
              ),
              const SizedBox(width: 8),
              _TaskChip(
                label: 'Math',
                icon: Icons.calculate_outlined,
                selected: selected == FrictionTaskType.math,
                onTap: () => onChanged(FrictionTaskType.math),
              ),
              const SizedBox(width: 8),
              _TaskChip(
                label: 'Typing',
                icon: Icons.keyboard_outlined,
                selected: selected == FrictionTaskType.typing,
                onTap: () => onChanged(FrictionTaskType.typing),
              ),
              const SizedBox(width: 8),
              _TaskChip(
                label: 'Wait',
                icon: Icons.hourglass_empty,
                selected: selected == FrictionTaskType.patience,
                onTap: () => onChanged(FrictionTaskType.patience),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TaskChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _TaskChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.primaryContainer.withAlpha(40)
                : AppColors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
            border: selected
                ? Border.all(
                    color: AppColors.primaryContainer.withAlpha(128), width: 1)
                : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 18,
                color: selected
                    ? AppColors.primaryContainer
                    : AppColors.onSurfaceVariant,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  fontSize: 10,
                  letterSpacing: 0.5,
                  color: selected
                      ? AppColors.primaryContainer
                      : AppColors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
