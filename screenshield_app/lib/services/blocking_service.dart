import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Entry point for the foreground task isolate.
@pragma('vm:entry-point')
void startCallback() {
  FlutterForegroundTask.setTaskHandler(AppBlockingTaskHandler());
}

/// Task handler that runs in the foreground service isolate.
/// Every second it checks if a blocked app is in the foreground and, if so,
/// sends a signal to the main isolate to show the friction screen.
class AppBlockingTaskHandler extends TaskHandler {
  static const _channel = MethodChannel('usage_stats');

  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {}

  @override
  void onRepeatEvent(DateTime timestamp) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final blockedJson = prefs.getString('blocked_app_packages') ?? '[]';
      final blocked = List<String>.from(jsonDecode(blockedJson));
      if (blocked.isEmpty) return;

      final foreground =
          await _channel.invokeMethod<String>('getForegroundApp') ?? '';
      if (foreground.isNotEmpty && blocked.contains(foreground)) {
        FlutterForegroundTask.sendDataToMain(
            {'action': 'block', 'package': foreground});
      }
    } catch (_) {}
  }

  @override
  Future<void> onDestroy(DateTime timestamp) async {}
}

/// Manages the foreground blocking service lifecycle.
class BlockingService {
  static void initForegroundTask() {
    FlutterForegroundTask.init(
      androidNotificationOptions: AndroidNotificationOptions(
        channelId: 'screen_shield_blocking',
        channelName: 'ScreenShield Active',
        channelDescription: 'App blocking is active',
        onlyAlertOnce: true,
      ),
      iosNotificationOptions: const IOSNotificationOptions(),
      foregroundTaskOptions: ForegroundTaskOptions(
        eventAction: ForegroundTaskEventAction.repeat(1000),
        autoRunOnBoot: true,
      ),
    );
  }

  static Future<void> start() async {
    if (await FlutterForegroundTask.isRunningService) return;
    await FlutterForegroundTask.startService(
      notificationTitle: 'ScreenShield Active',
      notificationText: 'Blocking selected apps',
      callback: startCallback,
    );
    // ServiceRequestResult returned but not needed; errors are swallowed
    // because blocking failures should not crash the app.
  }

  static Future<void> stop() async {
    if (!await FlutterForegroundTask.isRunningService) return;
    await FlutterForegroundTask.stopService();
  }
}
