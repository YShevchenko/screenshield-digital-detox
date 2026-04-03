import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'data/repositories/session_repository_impl.dart';
import 'data/repositories/schedule_repository_impl.dart';
import 'domain/services/focus_engine.dart';
import 'domain/services/stats_service.dart';
import 'domain/services/quote_service.dart';
import 'presentation/providers/app_provider.dart';
import 'services/ad_service.dart';
import 'services/iap_service.dart';
import 'services/blocking_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock orientation to portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set status bar style
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
  ));

  // Initialize foreground blocking service (Android only)
  BlockingService.initForegroundTask();

  // Initialize services
  final adService = AdService();
  final iapService = IapService();
  final focusEngine = FocusEngine();
  final statsService = StatsService();
  final quoteService = QuoteService();
  final sessionRepo = SessionRepositoryImpl();
  final scheduleRepo = ScheduleRepositoryImpl();

  // Initialize async services
  try {
    await adService.initialize();
    adService.loadBannerAd();
    adService.loadInterstitialAd();
  } catch (_) {
    // AdMob may not be available on all devices
  }

  await iapService.initialize();

  final appProvider = AppProvider(
    sessionRepository: sessionRepo,
    scheduleRepository: scheduleRepo,
    focusEngine: focusEngine,
    statsService: statsService,
    quoteService: quoteService,
    iapService: iapService,
  );

  await appProvider.initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: appProvider),
        ChangeNotifierProvider.value(value: iapService),
      ],
      child: const ScreenShieldApp(),
    ),
  );
}
