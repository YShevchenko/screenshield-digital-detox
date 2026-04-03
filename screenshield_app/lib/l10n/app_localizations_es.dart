// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'ScreenShield';

  @override
  String get silenceTheNoise => 'Silencia el Ruido.';

  @override
  String get yourDigitalSanctuary =>
      'Tu santuario digital esta activo. Elige tu enfoque o establece un nuevo limite.';

  @override
  String get scheduledBlocks => 'Bloques Programados';

  @override
  String get addNewSchedule => 'Agregar Nuevo Horario';

  @override
  String get startFocus => 'Iniciar Enfoque';

  @override
  String get deepFocusMode => 'Modo Enfoque Profundo';

  @override
  String get focusSession => 'Sesion de Enfoque';

  @override
  String get minutesAbbr => 'min';

  @override
  String get hoursAbbr => 'h';

  @override
  String get home => 'Inicio';

  @override
  String get stats => 'Estadisticas';

  @override
  String get settings => 'Ajustes';

  @override
  String get schedule => 'Horario';

  @override
  String get todaysFocus => 'Enfoque de Hoy';

  @override
  String get dailyGoal => 'Meta Diaria';

  @override
  String get currentStreak => 'Racha Actual';

  @override
  String get days => 'dias';

  @override
  String get day => 'dia';

  @override
  String get focusTime => 'Tiempo de Enfoque';

  @override
  String get sessionsCompleted => 'Sesiones Completadas';

  @override
  String get startSession => 'Iniciar Sesion';

  @override
  String get customMinutes => 'Personalizado';

  @override
  String get iNeedMyPhone => 'Necesito mi telefono';

  @override
  String get areYouSure => 'Estas seguro?';

  @override
  String get completeChallenge =>
      'Completa el desafio para desbloquear tu telefono';

  @override
  String get mathChallenge => 'Desafio Matematico';

  @override
  String get typingChallenge => 'Desafio de Escritura';

  @override
  String get patienceChallenge => 'Desafio de Paciencia';

  @override
  String solveProblem(int count) {
    return 'Resuelve $count problemas correctamente';
  }

  @override
  String get typeExactly => 'Escribe el pasaje exactamente como se muestra';

  @override
  String get waitPatiently => 'Espera pacientemente 60 segundos';

  @override
  String get correct => 'Correcto!';

  @override
  String get incorrect => 'Incorrecto, intenta de nuevo';

  @override
  String get challengeComplete => 'Desafio Completado';

  @override
  String get sessionComplete => 'Sesion Completada!';

  @override
  String get greatWork => 'Gran trabajo manteniendote enfocado!';

  @override
  String focusedFor(int minutes) {
    return 'Te enfocaste por $minutes minutos';
  }

  @override
  String get earlyExit => 'Sesion terminada antes de tiempo';

  @override
  String get keepGoing => 'Sigue adelante!';

  @override
  String get thisWeek => 'Esta Semana';

  @override
  String get thisMonth => 'Este Mes';

  @override
  String get allTime => 'Todo el Tiempo';

  @override
  String get totalFocusTime => 'Tiempo Total de Enfoque';

  @override
  String get averageDaily => 'Promedio Diario';

  @override
  String get bestStreak => 'Mejor Racha';

  @override
  String get weeklyOverview => 'Resumen Semanal';

  @override
  String get noDataYet => 'Sin datos aun. Inicia tu primera sesion de enfoque!';

  @override
  String get editSchedule => 'Editar Horario';

  @override
  String get startTime => 'Hora de Inicio';

  @override
  String get endTime => 'Hora de Fin';

  @override
  String get recurringDays => 'Dias Recurrentes';

  @override
  String get monday => 'L';

  @override
  String get tuesday => 'M';

  @override
  String get wednesday => 'Mi';

  @override
  String get thursday => 'J';

  @override
  String get friday => 'V';

  @override
  String get saturday => 'S';

  @override
  String get sunday => 'D';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get premium => 'Premium';

  @override
  String get upgradeToPro => 'Mejora a ScreenShield Pro';

  @override
  String get premiumDescription =>
      'Desbloquea todas las funciones: horarios ilimitados, todos los tipos de friccion, Enfoque Profundo, graficos de estadisticas y seguimiento de rachas.';

  @override
  String get premiumPrice => '\$14.99';

  @override
  String get oneTimePayment => 'Pago unico';

  @override
  String get restore => 'Restaurar Compras';

  @override
  String get strictMode => 'Modo Estricto';

  @override
  String get strictModeDesc =>
      'Deshabilitar la funcion de omision durante sesiones de enfoque';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get notificationsDesc =>
      'Gestionar alertas y recordatorios de enfoque';

  @override
  String get help => 'Ayuda y Soporte';

  @override
  String get helpDesc => 'Documentacion y FAQ';

  @override
  String get about => 'Acerca de ScreenShield';

  @override
  String get version => 'Version';

  @override
  String get privacyPolicy => 'Politica de Privacidad';

  @override
  String get termsOfService => 'Terminos de Servicio';

  @override
  String get dailyGoalMinutes => 'Meta Diaria (minutos)';

  @override
  String get defaultSessionLength => 'Duracion de Sesion Predeterminada';

  @override
  String matchPercentage(int percent) {
    return '$percent% Coincidencia';
  }

  @override
  String problemsRemaining(int count) {
    return '$count restantes';
  }

  @override
  String secondsRemaining(int count) {
    return '${count}s restantes';
  }

  @override
  String get activeNow => 'Activo Ahora';

  @override
  String get focusCompleted => 'Sesion de enfoque completada';

  @override
  String get unlock => 'Desbloquear';

  @override
  String get verifyIntent => 'Verificar Intencion';

  @override
  String get frictionDescription =>
      'La friccion es la guardiana del enfoque. Completa la tarea para continuar.';

  @override
  String get deepWorkQuote =>
      'El trabajo profundo es la capacidad de concentrarse sin distraccion en una tarea cognitivamente exigente.';

  @override
  String get selectDuration => 'Seleccionar Duracion';

  @override
  String get or => 'o';

  @override
  String get min25 => '25 min';

  @override
  String get min45 => '45 min';

  @override
  String get min60 => '60 min';

  @override
  String get min90 => '90 min';
}
