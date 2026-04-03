// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'ScreenShield';

  @override
  String get silenceTheNoise => 'Stille den Larm.';

  @override
  String get yourDigitalSanctuary =>
      'Dein digitales Heiligtum ist aktiv. Wahle deinen Fokus oder setze eine neue Grenze.';

  @override
  String get scheduledBlocks => 'Geplante Blocke';

  @override
  String get addNewSchedule => 'Neuen Zeitplan hinzufugen';

  @override
  String get startFocus => 'Fokus starten';

  @override
  String get deepFocusMode => 'Tiefer Fokus-Modus';

  @override
  String get focusSession => 'Fokus-Sitzung';

  @override
  String get minutesAbbr => 'Min';

  @override
  String get hoursAbbr => 'Std';

  @override
  String get home => 'Start';

  @override
  String get stats => 'Statistik';

  @override
  String get settings => 'Einstellungen';

  @override
  String get schedule => 'Zeitplan';

  @override
  String get todaysFocus => 'Heutiger Fokus';

  @override
  String get dailyGoal => 'Tagesziel';

  @override
  String get currentStreak => 'Aktuelle Serie';

  @override
  String get days => 'Tage';

  @override
  String get day => 'Tag';

  @override
  String get focusTime => 'Fokuszeit';

  @override
  String get sessionsCompleted => 'Abgeschlossene Sitzungen';

  @override
  String get startSession => 'Sitzung starten';

  @override
  String get customMinutes => 'Benutzerdefiniert';

  @override
  String get iNeedMyPhone => 'Ich brauche mein Handy';

  @override
  String get areYouSure => 'Bist du sicher?';

  @override
  String get completeChallenge =>
      'Schliesse die Aufgabe ab, um dein Handy zu entsperren';

  @override
  String get mathChallenge => 'Mathe-Aufgabe';

  @override
  String get typingChallenge => 'Tipp-Aufgabe';

  @override
  String get patienceChallenge => 'Geduld-Aufgabe';

  @override
  String solveProblem(int count) {
    return 'Lose $count Aufgaben korrekt';
  }

  @override
  String get typeExactly => 'Tippe den Text genau wie oben gezeigt';

  @override
  String get waitPatiently => 'Warte geduldig 60 Sekunden';

  @override
  String get correct => 'Richtig!';

  @override
  String get incorrect => 'Falsch, versuche es erneut';

  @override
  String get challengeComplete => 'Aufgabe erledigt';

  @override
  String get sessionComplete => 'Sitzung abgeschlossen!';

  @override
  String get greatWork => 'Grossartige Arbeit, fokussiert zu bleiben!';

  @override
  String focusedFor(int minutes) {
    return 'Du hast dich $minutes Minuten fokussiert';
  }

  @override
  String get earlyExit => 'Sitzung vorzeitig beendet';

  @override
  String get keepGoing => 'Weiter so!';

  @override
  String get thisWeek => 'Diese Woche';

  @override
  String get thisMonth => 'Dieser Monat';

  @override
  String get allTime => 'Gesamt';

  @override
  String get totalFocusTime => 'Gesamte Fokuszeit';

  @override
  String get averageDaily => 'Taglicher Durchschnitt';

  @override
  String get bestStreak => 'Beste Serie';

  @override
  String get weeklyOverview => 'Wochenubersicht';

  @override
  String get noDataYet => 'Noch keine Daten. Starte deine erste Fokus-Sitzung!';

  @override
  String get editSchedule => 'Zeitplan bearbeiten';

  @override
  String get startTime => 'Startzeit';

  @override
  String get endTime => 'Endzeit';

  @override
  String get recurringDays => 'Wiederkehrende Tage';

  @override
  String get monday => 'Mo';

  @override
  String get tuesday => 'Di';

  @override
  String get wednesday => 'Mi';

  @override
  String get thursday => 'Do';

  @override
  String get friday => 'Fr';

  @override
  String get saturday => 'Sa';

  @override
  String get sunday => 'So';

  @override
  String get save => 'Speichern';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get delete => 'Loschen';

  @override
  String get premium => 'Premium';

  @override
  String get upgradeToPro => 'Upgrade auf ScreenShield Pro';

  @override
  String get premiumDescription =>
      'Alle Funktionen freischalten: unbegrenzte Zeitplane, alle Reibungsarten, tiefer Fokus, Statistiken und Serien-Tracking.';

  @override
  String get premiumPrice => '14,99 \$';

  @override
  String get oneTimePayment => 'Einmalige Zahlung';

  @override
  String get restore => 'Kaufe wiederherstellen';

  @override
  String get strictMode => 'Strenger Modus';

  @override
  String get strictModeDesc => 'Umgehung wahrend Fokus-Sitzungen deaktivieren';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get notificationsDesc =>
      'Benachrichtigungen und Fokus-Erinnerungen verwalten';

  @override
  String get help => 'Hilfe & Support';

  @override
  String get helpDesc => 'Dokumentation & FAQ';

  @override
  String get about => 'Uber ScreenShield';

  @override
  String get version => 'Version';

  @override
  String get privacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get termsOfService => 'Nutzungsbedingungen';

  @override
  String get dailyGoalMinutes => 'Tagesziel (Minuten)';

  @override
  String get defaultSessionLength => 'Standard-Sitzungslange';

  @override
  String matchPercentage(int percent) {
    return '$percent% Ubereinstimmung';
  }

  @override
  String problemsRemaining(int count) {
    return '$count ubrig';
  }

  @override
  String secondsRemaining(int count) {
    return '${count}s ubrig';
  }

  @override
  String get activeNow => 'Jetzt aktiv';

  @override
  String get focusCompleted => 'Fokus-Sitzung abgeschlossen';

  @override
  String get unlock => 'Entsperren';

  @override
  String get verifyIntent => 'Absicht bestatigen';

  @override
  String get frictionDescription =>
      'Reibung ist der Wachter des Fokus. Schliesse die Aufgabe ab, um fortzufahren.';

  @override
  String get deepWorkQuote =>
      'Tiefes Arbeiten ist die Fahigkeit, sich ohne Ablenkung auf eine kognitiv anspruchsvolle Aufgabe zu konzentrieren.';

  @override
  String get selectDuration => 'Dauer wahlen';

  @override
  String get or => 'oder';

  @override
  String get min25 => '25 Min';

  @override
  String get min45 => '45 Min';

  @override
  String get min60 => '60 Min';

  @override
  String get min90 => '90 Min';
}
