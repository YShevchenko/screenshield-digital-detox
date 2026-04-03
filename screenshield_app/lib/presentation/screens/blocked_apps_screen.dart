import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:installed_apps/installed_apps.dart';
import 'package:installed_apps/app_info.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/theme/app_colors.dart';
import 'usage_permission_screen.dart';

/// Key used to persist blocked package names in SharedPreferences.
const _kBlockedAppsKey = 'blocked_app_packages';

/// Maximum apps a free user can block.
const _kFreeAppLimit = 3;

class BlockedAppsScreen extends StatefulWidget {
  final bool isPremium;

  const BlockedAppsScreen({super.key, required this.isPremium});

  @override
  State<BlockedAppsScreen> createState() => _BlockedAppsScreenState();
}

class _BlockedAppsScreenState extends State<BlockedAppsScreen>
    with WidgetsBindingObserver {
  List<AppInfo> _apps = [];
  Set<String> _blocked = {};
  bool _loading = true;
  bool _hasPermission = false;
  String _query = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _init();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Re-check permission when the user returns from system settings.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && !_hasPermission) {
      _checkPermission();
    }
  }

  Future<void> _checkPermission() async {
    final ok = await UsagePermissionScreen.hasPermission();
    if (mounted) setState(() => _hasPermission = ok);
    if (ok && _apps.isEmpty) _loadApps();
  }

  Future<void> _init() async {
    await _loadBlocked();
    await _checkPermission();
  }

  Future<void> _loadBlocked() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_kBlockedAppsKey) ?? '[]';
    setState(() {
      _blocked = Set<String>.from(jsonDecode(json) as List);
    });
  }

  Future<void> _saveBlocked() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kBlockedAppsKey, jsonEncode(_blocked.toList()));
  }

  Future<void> _loadApps() async {
    setState(() => _loading = true);
    try {
      // positional params: excludeSystemApps, withIcon
      final apps = await InstalledApps.getInstalledApps(true, true);
      apps.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      if (mounted) setState(() => _apps = apps);
    } catch (_) {
      // InstalledApps may fail on some emulators; show empty gracefully.
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _toggleApp(String packageName) {
    if (!_blocked.contains(packageName) &&
        !widget.isPremium &&
        _blocked.length >= _kFreeAppLimit) {
      _showFreeLimit();
      return;
    }
    setState(() {
      if (_blocked.contains(packageName)) {
        _blocked.remove(packageName);
      } else {
        _blocked.add(packageName);
      }
    });
    _saveBlocked();
  }

  void _showFreeLimit() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.surfaceContainerHigh,
        content: Text(
          'Free tier: block up to $_kFreeAppLimit apps. Upgrade to Pro for unlimited.',
          style: const TextStyle(color: AppColors.onSurface),
        ),
        action: SnackBarAction(
          label: 'UPGRADE',
          textColor: AppColors.primaryContainer,
          onPressed: () {},
        ),
      ),
    );
  }

  List<AppInfo> get _filtered {
    if (_query.isEmpty) return _apps;
    final q = _query.toLowerCase();
    return _apps
        .where((a) =>
            a.name.toLowerCase().contains(q) ||
            a.packageName.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Blocked Apps'),
        actions: [
          if (!widget.isPremium)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Text(
                  '${_blocked.length}/$_kFreeAppLimit',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: !_hasPermission
          ? UsagePermissionScreen(onGranted: _checkPermission)
          : Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: TextField(
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText: 'Search apps…',
                      prefixIcon: const Icon(Icons.search,
                          color: AppColors.onSurfaceVariant),
                      filled: true,
                      fillColor: AppColors.surfaceContainerLow,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: _loading
                      ? const Center(child: CircularProgressIndicator())
                      : _filtered.isEmpty
                          ? Center(
                              child: Text(
                                _query.isEmpty
                                    ? 'No apps found'
                                    : 'No results for "$_query"',
                                style: TextStyle(
                                    color: AppColors.onSurfaceVariant),
                              ),
                            )
                          : ListView.builder(
                              itemCount: _filtered.length,
                              itemBuilder: (context, index) {
                                final app = _filtered[index];
                                final pkg = app.packageName;
                                final isBlocked = _blocked.contains(pkg);
                                return ListTile(
                                  leading: app.icon != null
                                      ? Image.memory(
                                          app.icon!,
                                          width: 40,
                                          height: 40,
                                          errorBuilder: (ctx, err, st) =>
                                              const Icon(Icons.apps,
                                                  color:
                                                      AppColors.onSurfaceVariant),
                                        )
                                      : const Icon(Icons.apps,
                                          color: AppColors.onSurfaceVariant),
                                  title: Text(
                                    app.name,
                                    style: const TextStyle(
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  subtitle: Text(
                                    pkg,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  trailing: Switch(
                                    value: isBlocked,
                                    onChanged: (_) => _toggleApp(pkg),
                                    activeThumbColor: AppColors.primaryContainer,
                                  ),
                                  onTap: () => _toggleApp(pkg),
                                );
                              },
                            ),
                ),
              ],
            ),
    );
  }
}
