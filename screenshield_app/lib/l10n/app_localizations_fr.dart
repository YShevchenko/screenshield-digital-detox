// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'ScreenShield';

  @override
  String get silenceTheNoise => 'Faites taire le bruit.';

  @override
  String get yourDigitalSanctuary =>
      'Votre sanctuaire numérique est actif. Choisissez votre focus ou définissez une nouvelle limite.';

  @override
  String get scheduledBlocks => 'Vos blocs programmés';

  @override
  String get addNewSchedule => 'Ajouter un programme';

  @override
  String get startFocus => 'Commencer le focus';

  @override
  String get deepFocusMode => 'Mode focus profond';

  @override
  String get focusSession => 'Session de focus';

  @override
  String get minutesAbbr => 'min';

  @override
  String get hoursAbbr => 'h';

  @override
  String get home => 'Accueil';

  @override
  String get stats => 'Statistiques';

  @override
  String get settings => 'Paramètres';

  @override
  String get schedule => 'Programme';

  @override
  String get todaysFocus => 'Focus du jour';

  @override
  String get dailyGoal => 'Objectif quotidien';

  @override
  String get currentStreak => 'Série en cours';

  @override
  String get days => 'jours';

  @override
  String get day => 'jour';

  @override
  String get focusTime => 'Temps de focus';

  @override
  String get sessionsCompleted => 'Sessions terminées';

  @override
  String get startSession => 'Commencer la session';

  @override
  String get customMinutes => 'Personnalisé';

  @override
  String get iNeedMyPhone => 'J\'ai besoin de mon téléphone';

  @override
  String get areYouSure => 'Êtes-vous sûr ?';

  @override
  String get completeChallenge => 'Complétez le défi pour déverrouiller votre téléphone';

  @override
  String get mathChallenge => 'Défi mathématique';

  @override
  String get typingChallenge => 'Défi de frappe';

  @override
  String get patienceChallenge => 'Défi de patience';

  @override
  String solveProblem(int count) {
    return 'Résolvez $count problèmes correctement';
  }

  @override
  String get typeExactly => 'Tapez le passage exactement comme indiqué';

  @override
  String get waitPatiently => 'Attendez patiemment pendant 60 secondes';

  @override
  String get correct => 'Correct !';

  @override
  String get incorrect => 'Incorrect, réessayez';

  @override
  String get challengeComplete => 'Défi terminé';

  @override
  String get sessionComplete => 'Session terminée !';

  @override
  String get greatWork => 'Excellent travail de concentration !';

  @override
  String focusedFor(int minutes) {
    return 'Vous vous êtes concentré pendant $minutes minutes';
  }

  @override
  String get earlyExit => 'Session terminée prématurément';

  @override
  String get keepGoing => 'Continuez !';

  @override
  String get thisWeek => 'Cette semaine';

  @override
  String get thisMonth => 'Ce mois';

  @override
  String get allTime => 'Tout le temps';

  @override
  String get totalFocusTime => 'Temps de focus total';

  @override
  String get averageDaily => 'Moyenne quotidienne';

  @override
  String get bestStreak => 'Meilleure série';

  @override
  String get weeklyOverview => 'Aperçu hebdomadaire';

  @override
  String get noDataYet => 'Aucune donnée. Commencez votre première session de focus !';

  @override
  String get editSchedule => 'Modifier le programme';

  @override
  String get startTime => 'Heure de début';

  @override
  String get endTime => 'Heure de fin';

  @override
  String get recurringDays => 'Jours récurrents';

  @override
  String get monday => 'L';

  @override
  String get tuesday => 'M';

  @override
  String get wednesday => 'M';

  @override
  String get thursday => 'J';

  @override
  String get friday => 'V';

  @override
  String get saturday => 'S';

  @override
  String get sunday => 'D';

  @override
  String get save => 'Enregistrer';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get premium => 'Premium';

  @override
  String get upgradeToPro => 'Passer à ScreenShield Pro';

  @override
  String get premiumDescription =>
      'Débloquez toutes les fonctionnalités : programmes illimités, tous les types de friction, Focus profond, graphiques de statistiques et suivi des séries.';

  @override
  String get premiumPrice => '14,99 €';

  @override
  String get oneTimePayment => 'Paiement unique';

  @override
  String get restore => 'Restaurer les achats';

  @override
  String get strictMode => 'Mode strict';

  @override
  String get strictModeDesc =>
      'Désactiver le contournement pendant les sessions de focus';

  @override
  String get notifications => 'Préférences de notifications';

  @override
  String get notificationsDesc => 'Gérer les alertes et rappels de focus';

  @override
  String get help => 'Aide et support';

  @override
  String get helpDesc => 'Documentation et FAQ';

  @override
  String get about => 'À propos de ScreenShield';

  @override
  String get version => 'Version';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get termsOfService => 'Conditions d\'utilisation';

  @override
  String get dailyGoalMinutes => 'Objectif quotidien (minutes)';

  @override
  String get defaultSessionLength => 'Durée de session par défaut';

  @override
  String matchPercentage(int percent) {
    return '$percent% de correspondance';
  }

  @override
  String problemsRemaining(int count) {
    return '$count restants';
  }

  @override
  String secondsRemaining(int count) {
    return '${count}s restantes';
  }

  @override
  String get activeNow => 'Actif maintenant';

  @override
  String get focusCompleted => 'Session de focus terminée';

  @override
  String get unlock => 'Déverrouiller';

  @override
  String get verifyIntent => 'Vérifier l\'intention';

  @override
  String get frictionDescription =>
      'La friction est le gardien de la concentration. Complétez la tâche pour continuer.';

  @override
  String get deepWorkQuote =>
      'Le travail profond est la capacité de se concentrer sans distraction sur une tâche cognitivement exigeante.';

  @override
  String get selectDuration => 'Sélectionner la durée';

  @override
  String get or => 'ou';

  @override
  String get min25 => '25 min';

  @override
  String get min45 => '45 min';

  @override
  String get min60 => '60 min';

  @override
  String get min90 => '90 min';
}
