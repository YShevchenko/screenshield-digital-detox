import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_uk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('uk'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'ScreenShield'**
  String get appName;

  /// No description provided for @silenceTheNoise.
  ///
  /// In en, this message translates to:
  /// **'Silence The Noise.'**
  String get silenceTheNoise;

  /// No description provided for @yourDigitalSanctuary.
  ///
  /// In en, this message translates to:
  /// **'Your digital sanctuary is active. Choose your focus or set a new boundary.'**
  String get yourDigitalSanctuary;

  /// No description provided for @scheduledBlocks.
  ///
  /// In en, this message translates to:
  /// **'Your Scheduled Blocks'**
  String get scheduledBlocks;

  /// No description provided for @addNewSchedule.
  ///
  /// In en, this message translates to:
  /// **'Add New Schedule'**
  String get addNewSchedule;

  /// No description provided for @startFocus.
  ///
  /// In en, this message translates to:
  /// **'Start Focus'**
  String get startFocus;

  /// No description provided for @deepFocusMode.
  ///
  /// In en, this message translates to:
  /// **'Deep Focus Mode'**
  String get deepFocusMode;

  /// No description provided for @focusSession.
  ///
  /// In en, this message translates to:
  /// **'Focus Session'**
  String get focusSession;

  /// No description provided for @minutesAbbr.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minutesAbbr;

  /// No description provided for @hoursAbbr.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get hoursAbbr;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get stats;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// No description provided for @todaysFocus.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Focus'**
  String get todaysFocus;

  /// No description provided for @dailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily Goal'**
  String get dailyGoal;

  /// No description provided for @currentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current Streak'**
  String get currentStreak;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'day'**
  String get day;

  /// No description provided for @focusTime.
  ///
  /// In en, this message translates to:
  /// **'Focus Time'**
  String get focusTime;

  /// No description provided for @sessionsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Sessions Completed'**
  String get sessionsCompleted;

  /// No description provided for @startSession.
  ///
  /// In en, this message translates to:
  /// **'Start Session'**
  String get startSession;

  /// No description provided for @customMinutes.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get customMinutes;

  /// No description provided for @iNeedMyPhone.
  ///
  /// In en, this message translates to:
  /// **'I need my phone'**
  String get iNeedMyPhone;

  /// No description provided for @areYouSure.
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get areYouSure;

  /// No description provided for @completeChallenge.
  ///
  /// In en, this message translates to:
  /// **'Complete the challenge to unlock your phone'**
  String get completeChallenge;

  /// No description provided for @mathChallenge.
  ///
  /// In en, this message translates to:
  /// **'Math Challenge'**
  String get mathChallenge;

  /// No description provided for @typingChallenge.
  ///
  /// In en, this message translates to:
  /// **'Typing Challenge'**
  String get typingChallenge;

  /// No description provided for @patienceChallenge.
  ///
  /// In en, this message translates to:
  /// **'Patience Challenge'**
  String get patienceChallenge;

  /// No description provided for @solveProblem.
  ///
  /// In en, this message translates to:
  /// **'Solve {count} problems correctly'**
  String solveProblem(int count);

  /// No description provided for @typeExactly.
  ///
  /// In en, this message translates to:
  /// **'Type the passage exactly as shown'**
  String get typeExactly;

  /// No description provided for @waitPatiently.
  ///
  /// In en, this message translates to:
  /// **'Wait patiently for 60 seconds'**
  String get waitPatiently;

  /// No description provided for @correct.
  ///
  /// In en, this message translates to:
  /// **'Correct!'**
  String get correct;

  /// No description provided for @incorrect.
  ///
  /// In en, this message translates to:
  /// **'Incorrect, try again'**
  String get incorrect;

  /// No description provided for @challengeComplete.
  ///
  /// In en, this message translates to:
  /// **'Challenge Complete'**
  String get challengeComplete;

  /// No description provided for @sessionComplete.
  ///
  /// In en, this message translates to:
  /// **'Session Complete!'**
  String get sessionComplete;

  /// No description provided for @greatWork.
  ///
  /// In en, this message translates to:
  /// **'Great work staying focused!'**
  String get greatWork;

  /// No description provided for @focusedFor.
  ///
  /// In en, this message translates to:
  /// **'You focused for {minutes} minutes'**
  String focusedFor(int minutes);

  /// No description provided for @earlyExit.
  ///
  /// In en, this message translates to:
  /// **'Session ended early'**
  String get earlyExit;

  /// No description provided for @keepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going!'**
  String get keepGoing;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get thisWeek;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get thisMonth;

  /// No description provided for @allTime.
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get allTime;

  /// No description provided for @totalFocusTime.
  ///
  /// In en, this message translates to:
  /// **'Total Focus Time'**
  String get totalFocusTime;

  /// No description provided for @averageDaily.
  ///
  /// In en, this message translates to:
  /// **'Average Daily'**
  String get averageDaily;

  /// No description provided for @bestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best Streak'**
  String get bestStreak;

  /// No description provided for @weeklyOverview.
  ///
  /// In en, this message translates to:
  /// **'Weekly Overview'**
  String get weeklyOverview;

  /// No description provided for @noDataYet.
  ///
  /// In en, this message translates to:
  /// **'No data yet. Start your first focus session!'**
  String get noDataYet;

  /// No description provided for @editSchedule.
  ///
  /// In en, this message translates to:
  /// **'Edit Schedule'**
  String get editSchedule;

  /// No description provided for @startTime.
  ///
  /// In en, this message translates to:
  /// **'Start Time'**
  String get startTime;

  /// No description provided for @endTime.
  ///
  /// In en, this message translates to:
  /// **'End Time'**
  String get endTime;

  /// No description provided for @recurringDays.
  ///
  /// In en, this message translates to:
  /// **'Recurring Days'**
  String get recurringDays;

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In en, this message translates to:
  /// **'Th'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get friday;

  /// No description provided for @saturday.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get saturday;

  /// No description provided for @sunday.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get sunday;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @premium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premium;

  /// No description provided for @upgradeToPro.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to ScreenShield Pro'**
  String get upgradeToPro;

  /// No description provided for @premiumDescription.
  ///
  /// In en, this message translates to:
  /// **'Unlock all features: unlimited schedules, all friction types, Deep Focus, stats charts, and streak tracking.'**
  String get premiumDescription;

  /// No description provided for @premiumPrice.
  ///
  /// In en, this message translates to:
  /// **'\$14.99'**
  String get premiumPrice;

  /// No description provided for @oneTimePayment.
  ///
  /// In en, this message translates to:
  /// **'One-time payment'**
  String get oneTimePayment;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore Purchases'**
  String get restore;

  /// No description provided for @strictMode.
  ///
  /// In en, this message translates to:
  /// **'Strict Mode'**
  String get strictMode;

  /// No description provided for @strictModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Disable bypass functionality during focus sessions'**
  String get strictModeDesc;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notification Preferences'**
  String get notifications;

  /// No description provided for @notificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Manage alerts & focus reminders'**
  String get notificationsDesc;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get help;

  /// No description provided for @helpDesc.
  ///
  /// In en, this message translates to:
  /// **'Documentation & FAQ'**
  String get helpDesc;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About ScreenShield'**
  String get about;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @dailyGoalMinutes.
  ///
  /// In en, this message translates to:
  /// **'Daily Goal (minutes)'**
  String get dailyGoalMinutes;

  /// No description provided for @defaultSessionLength.
  ///
  /// In en, this message translates to:
  /// **'Default Session Length'**
  String get defaultSessionLength;

  /// No description provided for @matchPercentage.
  ///
  /// In en, this message translates to:
  /// **'{percent}% Match'**
  String matchPercentage(int percent);

  /// No description provided for @problemsRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count} remaining'**
  String problemsRemaining(int count);

  /// No description provided for @secondsRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count}s remaining'**
  String secondsRemaining(int count);

  /// No description provided for @activeNow.
  ///
  /// In en, this message translates to:
  /// **'Active Now'**
  String get activeNow;

  /// No description provided for @focusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Focus session completed'**
  String get focusCompleted;

  /// No description provided for @unlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlock;

  /// No description provided for @verifyIntent.
  ///
  /// In en, this message translates to:
  /// **'Verify Intent'**
  String get verifyIntent;

  /// No description provided for @frictionDescription.
  ///
  /// In en, this message translates to:
  /// **'Friction is the guardian of focus. Complete the task to proceed.'**
  String get frictionDescription;

  /// No description provided for @deepWorkQuote.
  ///
  /// In en, this message translates to:
  /// **'Deep work is the ability to focus without distraction on a cognitively demanding task.'**
  String get deepWorkQuote;

  /// No description provided for @selectDuration.
  ///
  /// In en, this message translates to:
  /// **'Select Duration'**
  String get selectDuration;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get or;

  /// No description provided for @min25.
  ///
  /// In en, this message translates to:
  /// **'25 min'**
  String get min25;

  /// No description provided for @min45.
  ///
  /// In en, this message translates to:
  /// **'45 min'**
  String get min45;

  /// No description provided for @min60.
  ///
  /// In en, this message translates to:
  /// **'60 min'**
  String get min60;

  /// No description provided for @min90.
  ///
  /// In en, this message translates to:
  /// **'90 min'**
  String get min90;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en', 'es', 'uk'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
