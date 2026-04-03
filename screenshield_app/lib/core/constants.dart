class AppConstants {
  AppConstants._();

  static const String appName = 'ScreenShield';
  static const String packageName = 'com.heldiglab.screenshield';

  // AdMob Test IDs
  static const String adMobBannerIdAndroid =
      'ca-app-pub-3940256099942544/6300978111';
  static const String adMobBannerIdIos =
      'ca-app-pub-3940256099942544/2934735716';
  static const String adMobInterstitialIdAndroid =
      'ca-app-pub-3940256099942544/1033173712';
  static const String adMobInterstitialIdIos =
      'ca-app-pub-3940256099942544/4411468910';

  // IAP Product IDs
  static const String premiumProductId = 'screenshield_pro';
  static const double premiumPrice = 14.99;

  // Default values
  static const int defaultSessionMinutes = 25;
  static const int defaultDailyGoalMinutes = 120;
  static const List<int> sessionPresets = [25, 45, 60, 90];

  // Friction task config
  static const int mathProblemsRequired = 5;
  static const int typingMinLength = 100;
  /// Free tier patience wait: 30 seconds (FR-032)
  static const int freePatienceWaitSeconds = 30;
  /// Premium patience wait: 60 seconds (FR-025 / FR-037)
  static const int premiumPatienceWaitSeconds = 60;
  // Deprecated alias kept for any legacy references
  static const int patienceWaitSeconds = freePatienceWaitSeconds;

  // Quote rotation interval in seconds
  static const int quoteRotationSeconds = 300;

  // Free tier limits
  static const int freeScheduleSlots = 1;

  // Database
  static const String dbName = 'screenshield.db';
  static const int dbVersion = 1;

  // SharedPreferences keys
  static const String keyIsPremium = 'is_premium';
  static const String keyDailyGoalMinutes = 'daily_goal_minutes';
  static const String keyDefaultSession = 'default_session_minutes';
  static const String keyStrictMode = 'strict_mode';
  static const String keyNotificationsEnabled = 'notifications_enabled';
  static const String keyConsentGiven = 'consent_given';
  /// Stores preferred friction task type index for premium users (FR-037)
  static const String keyPreferredFrictionTask = 'preferred_friction_task';
}
