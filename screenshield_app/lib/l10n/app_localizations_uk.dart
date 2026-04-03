// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appName => 'ScreenShield';

  @override
  String get silenceTheNoise => 'Заглуши Шум.';

  @override
  String get yourDigitalSanctuary =>
      'Ваш цифровий притулок активний. Оберiть фокус або встановiть нову межу.';

  @override
  String get scheduledBlocks => 'Заплановані Блоки';

  @override
  String get addNewSchedule => 'Додати Новий Розклад';

  @override
  String get startFocus => 'Почати Фокус';

  @override
  String get deepFocusMode => 'Режим Глибокого Фокусу';

  @override
  String get focusSession => 'Сесія Фокусу';

  @override
  String get minutesAbbr => 'хв';

  @override
  String get hoursAbbr => 'год';

  @override
  String get home => 'Головна';

  @override
  String get stats => 'Статистика';

  @override
  String get settings => 'Налаштування';

  @override
  String get schedule => 'Розклад';

  @override
  String get todaysFocus => 'Сьогоднiшнiй Фокус';

  @override
  String get dailyGoal => 'Денна Мета';

  @override
  String get currentStreak => 'Поточна Серія';

  @override
  String get days => 'днів';

  @override
  String get day => 'день';

  @override
  String get focusTime => 'Час Фокусу';

  @override
  String get sessionsCompleted => 'Завершені Сесії';

  @override
  String get startSession => 'Почати Сесію';

  @override
  String get customMinutes => 'Довільно';

  @override
  String get iNeedMyPhone => 'Мені потрібен телефон';

  @override
  String get areYouSure => 'Ви впевнені?';

  @override
  String get completeChallenge =>
      'Виконайте завдання, щоб розблокувати телефон';

  @override
  String get mathChallenge => 'Математичне Завдання';

  @override
  String get typingChallenge => 'Завдання на Набір';

  @override
  String get patienceChallenge => 'Завдання на Терпіння';

  @override
  String solveProblem(int count) {
    return 'Розв\'яжіть $count задач правильно';
  }

  @override
  String get typeExactly => 'Введіть текст точно так, як показано';

  @override
  String get waitPatiently => 'Терпляче зачекайте 60 секунд';

  @override
  String get correct => 'Правильно!';

  @override
  String get incorrect => 'Неправильно, спробуйте знову';

  @override
  String get challengeComplete => 'Завдання Виконано';

  @override
  String get sessionComplete => 'Сесію Завершено!';

  @override
  String get greatWork => 'Чудова робота, зберігаючи фокус!';

  @override
  String focusedFor(int minutes) {
    return 'Ви фокусувались $minutes хвилин';
  }

  @override
  String get earlyExit => 'Сесію завершено достроково';

  @override
  String get keepGoing => 'Продовжуйте!';

  @override
  String get thisWeek => 'Цей Тиждень';

  @override
  String get thisMonth => 'Цей Місяць';

  @override
  String get allTime => 'За Весь Час';

  @override
  String get totalFocusTime => 'Загальний Час Фокусу';

  @override
  String get averageDaily => 'Середній за День';

  @override
  String get bestStreak => 'Найкраща Серія';

  @override
  String get weeklyOverview => 'Огляд Тижня';

  @override
  String get noDataYet => 'Даних ще немає. Почніть першу сесію фокусу!';

  @override
  String get editSchedule => 'Редагувати Розклад';

  @override
  String get startTime => 'Час Початку';

  @override
  String get endTime => 'Час Закінчення';

  @override
  String get recurringDays => 'Дні Повторення';

  @override
  String get monday => 'Пн';

  @override
  String get tuesday => 'Вт';

  @override
  String get wednesday => 'Ср';

  @override
  String get thursday => 'Чт';

  @override
  String get friday => 'Пт';

  @override
  String get saturday => 'Сб';

  @override
  String get sunday => 'Нд';

  @override
  String get save => 'Зберегти';

  @override
  String get cancel => 'Скасувати';

  @override
  String get delete => 'Видалити';

  @override
  String get premium => 'Преміум';

  @override
  String get upgradeToPro => 'Оновити до ScreenShield Pro';

  @override
  String get premiumDescription =>
      'Розблокуйте всі функції: необмежені розклади, всі типи завдань, Глибокий Фокус, графіки статистики та відстеження серій.';

  @override
  String get premiumPrice => '\$14.99';

  @override
  String get oneTimePayment => 'Одноразовий платіж';

  @override
  String get restore => 'Відновити Покупки';

  @override
  String get strictMode => 'Суворий Режим';

  @override
  String get strictModeDesc => 'Вимкнути обхід під час сесій фокусу';

  @override
  String get notifications => 'Сповіщення';

  @override
  String get notificationsDesc => 'Керувати оповіщеннями та нагадуваннями';

  @override
  String get help => 'Допомога та Підтримка';

  @override
  String get helpDesc => 'Документація та FAQ';

  @override
  String get about => 'Про ScreenShield';

  @override
  String get version => 'Версія';

  @override
  String get privacyPolicy => 'Політика Конфіденційності';

  @override
  String get termsOfService => 'Умови Використання';

  @override
  String get dailyGoalMinutes => 'Денна Мета (хвилини)';

  @override
  String get defaultSessionLength => 'Тривалість Сесії за Замовчуванням';

  @override
  String matchPercentage(int percent) {
    return '$percent% Збіг';
  }

  @override
  String problemsRemaining(int count) {
    return '$count залишилось';
  }

  @override
  String secondsRemaining(int count) {
    return '$countс залишилось';
  }

  @override
  String get activeNow => 'Зараз Активно';

  @override
  String get focusCompleted => 'Сесію фокусу завершено';

  @override
  String get unlock => 'Розблокувати';

  @override
  String get verifyIntent => 'Підтвердити Намір';

  @override
  String get frictionDescription =>
      'Тертя — охоронець фокусу. Виконайте завдання, щоб продовжити.';

  @override
  String get deepWorkQuote =>
      'Глибока робота — це здатність зосереджуватися без відволікань на когнітивно складному завданні.';

  @override
  String get selectDuration => 'Обрати Тривалість';

  @override
  String get or => 'або';

  @override
  String get min25 => '25 хв';

  @override
  String get min45 => '45 хв';

  @override
  String get min60 => '60 хв';

  @override
  String get min90 => '90 хв';
}
