// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'ScreenShield';

  @override
  String get silenceTheNoise => 'ノイズを消そう。';

  @override
  String get yourDigitalSanctuary =>
      'デジタルの聖域が有効です。集中モードを選択するか、新しい制限を設定しましょう。';

  @override
  String get scheduledBlocks => 'スケジュールされたブロック';

  @override
  String get addNewSchedule => '新しいスケジュールを追加';

  @override
  String get startFocus => '集中開始';

  @override
  String get deepFocusMode => 'ディープフォーカスモード';

  @override
  String get focusSession => '集中セッション';

  @override
  String get minutesAbbr => '分';

  @override
  String get hoursAbbr => '時間';

  @override
  String get home => 'ホーム';

  @override
  String get stats => '統計';

  @override
  String get settings => '設定';

  @override
  String get schedule => 'スケジュール';

  @override
  String get todaysFocus => '今日の集中';

  @override
  String get dailyGoal => '日次目標';

  @override
  String get currentStreak => '現在の連続記録';

  @override
  String get days => '日';

  @override
  String get day => '日';

  @override
  String get focusTime => '集中時間';

  @override
  String get sessionsCompleted => '完了したセッション';

  @override
  String get startSession => 'セッション開始';

  @override
  String get customMinutes => 'カスタム';

  @override
  String get iNeedMyPhone => 'スマホが必要です';

  @override
  String get areYouSure => '本当ですか？';

  @override
  String get completeChallenge => 'チャレンジをクリアして端末のロックを解除';

  @override
  String get mathChallenge => '計算チャレンジ';

  @override
  String get typingChallenge => 'タイピングチャレンジ';

  @override
  String get patienceChallenge => '忍耐チャレンジ';

  @override
  String solveProblem(int count) {
    return '$count問を正確に解いてください';
  }

  @override
  String get typeExactly => '表示されたとおりに正確に入力してください';

  @override
  String get waitPatiently => '60秒間お待ちください';

  @override
  String get correct => '正解！';

  @override
  String get incorrect => '不正解、もう一度';

  @override
  String get challengeComplete => 'チャレンジ完了';

  @override
  String get sessionComplete => 'セッション完了！';

  @override
  String get greatWork => '集中し続けてすばらしい！';

  @override
  String focusedFor(int minutes) {
    return '$minutes分間集中しました';
  }

  @override
  String get earlyExit => 'セッションが早期終了しました';

  @override
  String get keepGoing => '続けよう！';

  @override
  String get thisWeek => '今週';

  @override
  String get thisMonth => '今月';

  @override
  String get allTime => '全期間';

  @override
  String get totalFocusTime => '合計集中時間';

  @override
  String get averageDaily => '1日の平均';

  @override
  String get bestStreak => 'ベスト連続記録';

  @override
  String get weeklyOverview => '週間概要';

  @override
  String get noDataYet => 'まだデータがありません。最初の集中セッションを始めましょう！';

  @override
  String get editSchedule => 'スケジュール編集';

  @override
  String get startTime => '開始時間';

  @override
  String get endTime => '終了時間';

  @override
  String get recurringDays => '繰り返し曜日';

  @override
  String get monday => '月';

  @override
  String get tuesday => '火';

  @override
  String get wednesday => '水';

  @override
  String get thursday => '木';

  @override
  String get friday => '金';

  @override
  String get saturday => '土';

  @override
  String get sunday => '日';

  @override
  String get save => '保存';

  @override
  String get cancel => 'キャンセル';

  @override
  String get delete => '削除';

  @override
  String get premium => 'プレミアム';

  @override
  String get upgradeToPro => 'ScreenShield Proにアップグレード';

  @override
  String get premiumDescription =>
      'すべての機能をアンロック：無制限のスケジュール、すべての摩擦タイプ、ディープフォーカス、統計チャート、連続記録トラッキング。';

  @override
  String get premiumPrice => '\$14.99';

  @override
  String get oneTimePayment => '1回限りの支払い';

  @override
  String get restore => '購入を復元';

  @override
  String get strictMode => '厳格モード';

  @override
  String get strictModeDesc =>
      '集中セッション中のバイパス機能を無効にする';

  @override
  String get notifications => '通知設定';

  @override
  String get notificationsDesc => 'アラートと集中リマインダーを管理';

  @override
  String get help => 'ヘルプ＆サポート';

  @override
  String get helpDesc => 'ドキュメント＆FAQ';

  @override
  String get about => 'ScreenShieldについて';

  @override
  String get version => 'バージョン';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get termsOfService => '利用規約';

  @override
  String get dailyGoalMinutes => '1日の目標（分）';

  @override
  String get defaultSessionLength => 'デフォルトのセッション時間';

  @override
  String matchPercentage(int percent) {
    return '$percent% 一致';
  }

  @override
  String problemsRemaining(int count) {
    return 'あと$count問';
  }

  @override
  String secondsRemaining(int count) {
    return '残り${count}秒';
  }

  @override
  String get activeNow => '現在アクティブ';

  @override
  String get focusCompleted => '集中セッション完了';

  @override
  String get unlock => 'ロック解除';

  @override
  String get verifyIntent => '意図を確認';

  @override
  String get frictionDescription =>
      '摩擦は集中の守護者。タスクを完了して進みましょう。';

  @override
  String get deepWorkQuote =>
      'ディープワークとは、認知的に要求の高いタスクに注意散漫にならず集中する能力です。';

  @override
  String get selectDuration => '時間を選択';

  @override
  String get or => 'または';

  @override
  String get min25 => '25分';

  @override
  String get min45 => '45分';

  @override
  String get min60 => '60分';

  @override
  String get min90 => '90分';
}
