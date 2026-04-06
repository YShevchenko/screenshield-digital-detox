// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'ScreenShield';

  @override
  String get silenceTheNoise => '소음을 차단하세요.';

  @override
  String get yourDigitalSanctuary =>
      '디지털 안식처가 활성화되었습니다. 집중 모드를 선택하거나 새로운 제한을 설정하세요.';

  @override
  String get scheduledBlocks => '예약된 차단 목록';

  @override
  String get addNewSchedule => '새 스케줄 추가';

  @override
  String get startFocus => '집중 시작';

  @override
  String get deepFocusMode => '딥 포커스 모드';

  @override
  String get focusSession => '집중 세션';

  @override
  String get minutesAbbr => '분';

  @override
  String get hoursAbbr => '시간';

  @override
  String get home => '홈';

  @override
  String get stats => '통계';

  @override
  String get settings => '설정';

  @override
  String get schedule => '일정';

  @override
  String get todaysFocus => '오늘의 집중';

  @override
  String get dailyGoal => '일일 목표';

  @override
  String get currentStreak => '현재 연속 기록';

  @override
  String get days => '일';

  @override
  String get day => '일';

  @override
  String get focusTime => '집중 시간';

  @override
  String get sessionsCompleted => '완료된 세션';

  @override
  String get startSession => '세션 시작';

  @override
  String get customMinutes => '사용자 지정';

  @override
  String get iNeedMyPhone => '휴대폰이 필요해요';

  @override
  String get areYouSure => '정말인가요?';

  @override
  String get completeChallenge => '챌린지를 완료하여 휴대폰 잠금 해제';

  @override
  String get mathChallenge => '수학 챌린지';

  @override
  String get typingChallenge => '타이핑 챌린지';

  @override
  String get patienceChallenge => '인내 챌린지';

  @override
  String solveProblem(int count) {
    return '$count개의 문제를 맞혀야 합니다';
  }

  @override
  String get typeExactly => '표시된 대로 정확히 입력하세요';

  @override
  String get waitPatiently => '60초간 기다려 주세요';

  @override
  String get correct => '정답!';

  @override
  String get incorrect => '오답입니다, 다시 시도하세요';

  @override
  String get challengeComplete => '챌린지 완료';

  @override
  String get sessionComplete => '세션 완료!';

  @override
  String get greatWork => '집중을 잘 유지했어요!';

  @override
  String focusedFor(int minutes) {
    return '$minutes분 동안 집중했습니다';
  }

  @override
  String get earlyExit => '세션이 일찍 종료되었습니다';

  @override
  String get keepGoing => '계속하세요!';

  @override
  String get thisWeek => '이번 주';

  @override
  String get thisMonth => '이번 달';

  @override
  String get allTime => '전체 기간';

  @override
  String get totalFocusTime => '총 집중 시간';

  @override
  String get averageDaily => '일일 평균';

  @override
  String get bestStreak => '최고 연속 기록';

  @override
  String get weeklyOverview => '주간 요약';

  @override
  String get noDataYet => '아직 데이터가 없습니다. 첫 집중 세션을 시작하세요!';

  @override
  String get editSchedule => '스케줄 편집';

  @override
  String get startTime => '시작 시간';

  @override
  String get endTime => '종료 시간';

  @override
  String get recurringDays => '반복 요일';

  @override
  String get monday => '월';

  @override
  String get tuesday => '화';

  @override
  String get wednesday => '수';

  @override
  String get thursday => '목';

  @override
  String get friday => '금';

  @override
  String get saturday => '토';

  @override
  String get sunday => '일';

  @override
  String get save => '저장';

  @override
  String get cancel => '취소';

  @override
  String get delete => '삭제';

  @override
  String get premium => '프리미엄';

  @override
  String get upgradeToPro => 'ScreenShield Pro로 업그레이드';

  @override
  String get premiumDescription =>
      '모든 기능 잠금 해제: 무제한 스케줄, 모든 마찰 유형, 딥 포커스, 통계 차트, 연속 기록 추적.';

  @override
  String get premiumPrice => '\$14.99';

  @override
  String get oneTimePayment => '1회 결제';

  @override
  String get restore => '구매 복원';

  @override
  String get strictMode => '엄격 모드';

  @override
  String get strictModeDesc =>
      '집중 세션 중 우회 기능 비활성화';

  @override
  String get notifications => '알림 설정';

  @override
  String get notificationsDesc => '알림 및 집중 리마인더 관리';

  @override
  String get help => '도움말 및 지원';

  @override
  String get helpDesc => '문서 및 FAQ';

  @override
  String get about => 'ScreenShield 정보';

  @override
  String get version => '버전';

  @override
  String get privacyPolicy => '개인정보 처리방침';

  @override
  String get termsOfService => '서비스 약관';

  @override
  String get dailyGoalMinutes => '일일 목표 (분)';

  @override
  String get defaultSessionLength => '기본 세션 길이';

  @override
  String matchPercentage(int percent) {
    return '$percent% 일치';
  }

  @override
  String problemsRemaining(int count) {
    return '$count개 남음';
  }

  @override
  String secondsRemaining(int count) {
    return '${count}초 남음';
  }

  @override
  String get activeNow => '현재 활성';

  @override
  String get focusCompleted => '집중 세션 완료';

  @override
  String get unlock => '잠금 해제';

  @override
  String get verifyIntent => '의도 확인';

  @override
  String get frictionDescription =>
      '마찰은 집중의 수호자입니다. 과제를 완료하여 진행하세요.';

  @override
  String get deepWorkQuote =>
      '딥 워크란 인지적으로 까다로운 과제에 방해 없이 집중하는 능력입니다.';

  @override
  String get selectDuration => '시간 선택';

  @override
  String get or => '또는';

  @override
  String get min25 => '25분';

  @override
  String get min45 => '45분';

  @override
  String get min60 => '60분';

  @override
  String get min90 => '90분';
}
