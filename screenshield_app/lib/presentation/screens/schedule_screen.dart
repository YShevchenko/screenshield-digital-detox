import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants.dart';
import '../../domain/models/schedule_block.dart';
import '../providers/app_provider.dart';
import '../widgets/schedule_grid.dart';
import 'blocked_apps_screen.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final canAdd = provider.isPremium ||
            provider.schedules.length < AppConstants.freeScheduleSlots;

        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Define Your\nQuiet Hours',
                      style:
                          Theme.of(context).textTheme.displaySmall?.copyWith(
                                height: 0.9,
                                letterSpacing: -2,
                              ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'INTENTIONAL FOCUS',
                      style:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.primary,
                                letterSpacing: 3,
                              ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: ScheduleGrid(
                  schedules: provider.schedules,
                  canAdd: canAdd,
                  onTap: (schedule) {
                    _openEditor(context, provider, existing: schedule);
                  },
                  onAdd: () {
                    if (canAdd) {
                      _openEditor(context, provider);
                    } else {
                      _showPremiumPrompt(context);
                    }
                  },
                ),
              ),
            ),
            if (!provider.isPremium &&
                provider.schedules.length >= AppConstants.freeScheduleSlots)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Upgrade to Premium for unlimited schedule slots.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.primary,
                          ),
                    ),
                  ),
                ),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 120)),
          ],
        );
      },
    );
  }

  void _openEditor(BuildContext context, AppProvider provider,
      {ScheduleBlock? existing}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _ScheduleEditorScreen(
          existing: existing,
          onSave: (schedule) async {
            if (existing != null) {
              await provider.updateSchedule(schedule);
            } else {
              await provider.addSchedule(schedule);
            }
          },
          onDelete: existing != null
              ? () async {
                  await provider.deleteSchedule(existing.id);
                }
              : null,
        ),
      ),
    );
  }

  void _showPremiumPrompt(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.surfaceContainerHigh,
        content: const Text(
          'Upgrade to Premium for unlimited schedules.',
          style: TextStyle(color: AppColors.onSurface),
        ),
        action: SnackBarAction(
          label: 'UPGRADE',
          textColor: AppColors.primaryContainer,
          onPressed: () {
            // Navigate to settings / premium
          },
        ),
      ),
    );
  }
}

class _ScheduleEditorScreen extends StatefulWidget {
  final ScheduleBlock? existing;
  final Future<void> Function(ScheduleBlock) onSave;
  final Future<void> Function()? onDelete;

  const _ScheduleEditorScreen({
    this.existing,
    required this.onSave,
    this.onDelete,
  });

  @override
  State<_ScheduleEditorScreen> createState() => _ScheduleEditorScreenState();
}

class _ScheduleEditorScreenState extends State<_ScheduleEditorScreen> {
  late TextEditingController _nameController;
  late TimeOfDay _startTime;
  late TimeOfDay _endTime;
  late List<int> _selectedDays;
  final _uuid = const Uuid();

  @override
  void initState() {
    super.initState();
    _nameController =
        TextEditingController(text: widget.existing?.name ?? '');
    _startTime =
        widget.existing?.startTime ?? const TimeOfDay(hour: 9, minute: 0);
    _endTime =
        widget.existing?.endTime ?? const TimeOfDay(hour: 17, minute: 0);
    _selectedDays =
        widget.existing?.daysOfWeek ?? [1, 2, 3, 4, 5]; // Mon-Fri default
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.existing != null ? 'Edit Schedule' : 'New Schedule',
        ),
        actions: [
          if (widget.onDelete != null)
            IconButton(
              icon: const Icon(Icons.delete_outline, color: AppColors.error),
              onPressed: _confirmDelete,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Name
            Text(
              'SCHEDULE NAME',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.primary,
                    letterSpacing: 3,
                  ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nameController,
              style: const TextStyle(
                fontFamily: 'Manrope',
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
              decoration: const InputDecoration(
                hintText: 'e.g. Work Mode, Bedtime Focus',
              ),
            ),
            const SizedBox(height: 32),

            // Start time
            _TimeCard(
              label: 'Start Time',
              sublabel: 'COMMENCE',
              time: _startTime,
              icon: Icons.schedule,
              onTap: () => _pickTime(isStart: true),
            ),
            const SizedBox(height: 16),

            // End time
            _TimeCard(
              label: 'End Time',
              sublabel: 'CONCLUDE',
              time: _endTime,
              icon: Icons.timer_off,
              onTap: () => _pickTime(isStart: false),
            ),
            const SizedBox(height: 32),

            // Days
            Text(
              'Recurring Days',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: _buildDayButtons(),
              ),
            ),
            const SizedBox(height: 32),

            // Blocked apps shortcut
            Consumer<AppProvider>(
              builder: (context, provider, _) => GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => BlockedAppsScreen(
                      isPremium: provider.isPremium,
                    ),
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.block,
                          color: AppColors.primaryContainer),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Apps to Block',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                color: AppColors.onSurface,
                              ),
                            ),
                            Text(
                              provider.isPremium
                                  ? 'Unlimited apps'
                                  : 'Up to 3 apps (free tier)',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right,
                          color: AppColors.onSurfaceVariant),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 48),

            // Save button
            SizedBox(
              width: double.infinity,
              child: GestureDetector(
                onTap: _save,
                child: Container(
                  height: 64,
                  decoration: BoxDecoration(
                    gradient: AppColors.emberGradient,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'SAVE SCHEDULE',
                        style: TextStyle(
                          fontFamily: 'Manrope',
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                          letterSpacing: 3,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildDayButtons() {
    const labels = ['M', 'T', 'W', 'Th', 'F', 'S', 'S'];
    return List.generate(7, (i) {
      final dayNum = i + 1;
      final selected = _selectedDays.contains(dayNum);
      return GestureDetector(
        onTap: () {
          setState(() {
            if (selected) {
              _selectedDays.remove(dayNum);
            } else {
              _selectedDays.add(dayNum);
            }
          });
        },
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: selected ? AppColors.primaryContainer : Colors.transparent,
            border: selected
                ? null
                : Border.all(color: AppColors.outlineVariant),
          ),
          child: Center(
            child: Text(
              labels[i],
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: selected
                    ? AppColors.onPrimary
                    : AppColors.onSurfaceVariant,
              ),
            ),
          ),
        ),
      );
    });
  }

  Future<void> _pickTime({required bool isStart}) async {
    final initial = isStart ? _startTime : _endTime;
    final picked = await showTimePicker(
      context: context,
      initialTime: initial,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primaryContainer,
              surface: AppColors.surfaceContainer,
              onSurface: AppColors.onSurface,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startTime = picked;
        } else {
          _endTime = picked;
        }
      });
    }
  }

  void _save() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a schedule name')),
      );
      return;
    }
    if (_selectedDays.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one day')),
      );
      return;
    }

    final schedule = ScheduleBlock(
      id: widget.existing?.id ?? _uuid.v4(),
      name: name,
      startTime: _startTime,
      endTime: _endTime,
      daysOfWeek: _selectedDays..sort(),
      isActive: widget.existing?.isActive ?? true,
    );

    widget.onSave(schedule);
    Navigator.pop(context);
  }

  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: AppColors.surfaceContainer,
          title: const Text('Delete Schedule'),
          content: const Text('Are you sure you want to delete this schedule?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                widget.onDelete!();
                Navigator.pop(ctx);
                Navigator.pop(context);
              },
              child: const Text('Delete',
                  style: TextStyle(color: AppColors.error)),
            ),
          ],
        );
      },
    );
  }
}

class _TimeCard extends StatelessWidget {
  final String label;
  final String sublabel;
  final TimeOfDay time;
  final IconData icon;
  final VoidCallback onTap;

  const _TimeCard({
    required this.label,
    required this.sublabel,
    required this.time,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(24),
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
                      sublabel,
                      style:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                letterSpacing: 3,
                              ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      label,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                ),
                Icon(icon, color: AppColors.primaryContainer),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  hour.toString().padLeft(2, '0'),
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w800,
                    fontSize: 48,
                    color: AppColors.onSurface,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    ':',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontWeight: FontWeight.w700,
                      fontSize: 36,
                      color: AppColors.outlineVariant,
                    ),
                  ),
                ),
                Text(
                  minute,
                  style: const TextStyle(
                    fontFamily: 'Manrope',
                    fontWeight: FontWeight.w800,
                    fontSize: 48,
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    period,
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
