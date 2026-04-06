// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'ScreenShield';

  @override
  String get silenceTheNoise => 'أسكت الضوضاء.';

  @override
  String get yourDigitalSanctuary =>
      'ملاذك الرقمي نشط. اختر تركيزك أو حدد حدوداً جديدة.';

  @override
  String get scheduledBlocks => 'فترات الحظر المجدولة';

  @override
  String get addNewSchedule => 'إضافة جدول جديد';

  @override
  String get startFocus => 'بدء التركيز';

  @override
  String get deepFocusMode => 'وضع التركيز العميق';

  @override
  String get focusSession => 'جلسة تركيز';

  @override
  String get minutesAbbr => 'دقيقة';

  @override
  String get hoursAbbr => 'سا';

  @override
  String get home => 'الرئيسية';

  @override
  String get stats => 'الإحصائيات';

  @override
  String get settings => 'الإعدادات';

  @override
  String get schedule => 'الجدول';

  @override
  String get todaysFocus => 'تركيز اليوم';

  @override
  String get dailyGoal => 'الهدف اليومي';

  @override
  String get currentStreak => 'السلسلة الحالية';

  @override
  String get days => 'أيام';

  @override
  String get day => 'يوم';

  @override
  String get focusTime => 'وقت التركيز';

  @override
  String get sessionsCompleted => 'الجلسات المكتملة';

  @override
  String get startSession => 'بدء الجلسة';

  @override
  String get customMinutes => 'مخصص';

  @override
  String get iNeedMyPhone => 'أحتاج هاتفي';

  @override
  String get areYouSure => 'هل أنت متأكد؟';

  @override
  String get completeChallenge => 'أكمل التحدي لفتح قفل هاتفك';

  @override
  String get mathChallenge => 'تحدي الرياضيات';

  @override
  String get typingChallenge => 'تحدي الكتابة';

  @override
  String get patienceChallenge => 'تحدي الصبر';

  @override
  String solveProblem(int count) {
    return 'حل $count مسائل بشكل صحيح';
  }

  @override
  String get typeExactly => 'اكتب النص تماماً كما هو معروض';

  @override
  String get waitPatiently => 'انتظر بصبر لمدة 60 ثانية';

  @override
  String get correct => 'صحيح!';

  @override
  String get incorrect => 'خطأ، حاول مرة أخرى';

  @override
  String get challengeComplete => 'التحدي مكتمل';

  @override
  String get sessionComplete => 'اكتملت الجلسة!';

  @override
  String get greatWork => 'عمل رائع في الحفاظ على التركيز!';

  @override
  String focusedFor(int minutes) {
    return 'لقد ركزت لمدة $minutes دقيقة';
  }

  @override
  String get earlyExit => 'انتهت الجلسة مبكراً';

  @override
  String get keepGoing => 'استمر!';

  @override
  String get thisWeek => 'هذا الأسبوع';

  @override
  String get thisMonth => 'هذا الشهر';

  @override
  String get allTime => 'كل الأوقات';

  @override
  String get totalFocusTime => 'إجمالي وقت التركيز';

  @override
  String get averageDaily => 'المعدل اليومي';

  @override
  String get bestStreak => 'أفضل سلسلة';

  @override
  String get weeklyOverview => 'نظرة أسبوعية';

  @override
  String get noDataYet => 'لا توجد بيانات بعد. ابدأ أول جلسة تركيز!';

  @override
  String get editSchedule => 'تعديل الجدول';

  @override
  String get startTime => 'وقت البدء';

  @override
  String get endTime => 'وقت الانتهاء';

  @override
  String get recurringDays => 'الأيام المتكررة';

  @override
  String get monday => 'ن';

  @override
  String get tuesday => 'ث';

  @override
  String get wednesday => 'ر';

  @override
  String get thursday => 'خ';

  @override
  String get friday => 'ج';

  @override
  String get saturday => 'س';

  @override
  String get sunday => 'ح';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String get premium => 'مميز';

  @override
  String get upgradeToPro => 'الترقية إلى ScreenShield Pro';

  @override
  String get premiumDescription =>
      'افتح جميع الميزات: جداول غير محدودة، جميع أنواع الاحتكاك، التركيز العميق، مخططات الإحصائيات، وتتبع التسلسل.';

  @override
  String get premiumPrice => '\$14.99';

  @override
  String get oneTimePayment => 'دفعة واحدة';

  @override
  String get restore => 'استعادة المشتريات';

  @override
  String get strictMode => 'الوضع الصارم';

  @override
  String get strictModeDesc =>
      'تعطيل وظيفة التجاوز أثناء جلسات التركيز';

  @override
  String get notifications => 'تفضيلات الإشعارات';

  @override
  String get notificationsDesc => 'إدارة التنبيهات وتذكيرات التركيز';

  @override
  String get help => 'المساعدة والدعم';

  @override
  String get helpDesc => 'الوثائق والأسئلة الشائعة';

  @override
  String get about => 'حول ScreenShield';

  @override
  String get version => 'الإصدار';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get termsOfService => 'شروط الخدمة';

  @override
  String get dailyGoalMinutes => 'الهدف اليومي (دقائق)';

  @override
  String get defaultSessionLength => 'مدة الجلسة الافتراضية';

  @override
  String matchPercentage(int percent) {
    return '$percent% تطابق';
  }

  @override
  String problemsRemaining(int count) {
    return '$count متبقية';
  }

  @override
  String secondsRemaining(int count) {
    return '${count} ثانية متبقية';
  }

  @override
  String get activeNow => 'نشط الآن';

  @override
  String get focusCompleted => 'اكتملت جلسة التركيز';

  @override
  String get unlock => 'فتح القفل';

  @override
  String get verifyIntent => 'التحقق من النية';

  @override
  String get frictionDescription =>
      'الاحتكاك هو حارس التركيز. أكمل المهمة للمتابعة.';

  @override
  String get deepWorkQuote =>
      'العمل العميق هو القدرة على التركيز دون تشتيت على مهمة تتطلب جهداً ذهنياً.';

  @override
  String get selectDuration => 'اختر المدة';

  @override
  String get or => 'أو';

  @override
  String get min25 => '25 دقيقة';

  @override
  String get min45 => '45 دقيقة';

  @override
  String get min60 => '60 دقيقة';

  @override
  String get min90 => '90 دقيقة';
}
