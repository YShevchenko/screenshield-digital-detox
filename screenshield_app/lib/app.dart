import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_theme.dart';
import 'presentation/providers/app_provider.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/screens/stats_screen.dart';
import 'presentation/screens/schedule_screen.dart';
import 'presentation/screens/settings_screen.dart';
import 'presentation/screens/friction_screen.dart';

class ScreenShieldApp extends StatelessWidget {
  const ScreenShieldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ScreenShield',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('de'),
        Locale('es'),
        Locale('uk'),
      ],
      home: const _MainShell(),
    );
  }
}

class _MainShell extends StatefulWidget {
  const _MainShell();

  @override
  State<_MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<_MainShell> {
  int _currentIndex = 0;
  // Track whether friction is already shown to avoid stacking.
  bool _frictionVisible = false;

  final _screens = const [
    HomeScreen(),
    StatsScreen(),
    ScheduleScreen(),
    SettingsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    FlutterForegroundTask.initCommunicationPort();
    FlutterForegroundTask.addTaskDataCallback(_onBlockingData);
  }

  void _onBlockingData(Object data) {
    if (data is Map && data['action'] == 'block' && !_frictionVisible) {
      _showFrictionScreen();
    }
  }

  void _showFrictionScreen() {
    final provider = context.read<AppProvider>();
    setState(() => _frictionVisible = true);
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            fullscreenDialog: true,
            builder: (_) => FrictionScreen(
              isDeepFocus: false,
              isPremium: provider.isPremium,
              preferredTaskType: provider.preferredFrictionTask,
              onComplete: () {
                Navigator.of(context).pop();
              },
            ),
          ),
        )
        .whenComplete(() => setState(() => _frictionVisible = false));
  }

  @override
  void dispose() {
    FlutterForegroundTask.removeTaskDataCallback(_onBlockingData);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: IndexedStack(
          index: _currentIndex,
          children: _screens,
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest.withAlpha(230),
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.emberShadow,
              blurRadius: 48,
              offset: const Offset(0, -24),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(24),
          ),
          child: NavigationBar(
            selectedIndex: _currentIndex,
            onDestinationSelected: (i) => setState(() => _currentIndex = i),
            height: 72,
            labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
            destinations: [
              _buildDestination(
                icon: Icons.home_filled,
                selectedIcon: Icons.home_filled,
                label: 'Home',
                index: 0,
              ),
              _buildDestination(
                icon: Icons.query_stats,
                selectedIcon: Icons.query_stats,
                label: 'Stats',
                index: 1,
              ),
              _buildDestination(
                icon: Icons.timer_outlined,
                selectedIcon: Icons.timer,
                label: 'Schedule',
                index: 2,
              ),
              _buildDestination(
                icon: Icons.settings_outlined,
                selectedIcon: Icons.settings,
                label: 'Settings',
                index: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  NavigationDestination _buildDestination({
    required IconData icon,
    required IconData selectedIcon,
    required String label,
    required int index,
  }) {
    final isSelected = _currentIndex == index;
    return NavigationDestination(
      icon: Icon(
        icon,
        color: isSelected ? AppColors.background : AppColors.onSurface.withAlpha(153),
      ),
      selectedIcon: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: AppColors.emberGradient,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(selectedIcon, color: AppColors.background),
      ),
      label: label,
    );
  }
}
