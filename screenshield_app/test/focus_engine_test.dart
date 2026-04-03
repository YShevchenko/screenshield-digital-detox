import 'package:flutter_test/flutter_test.dart';
import 'package:screenshield/domain/services/focus_engine.dart';

void main() {
  late FocusEngine engine;

  setUp(() {
    engine = FocusEngine();
  });

  tearDown(() {
    engine.dispose();
  });

  group('FocusEngine', () {
    test('starts in idle state', () {
      expect(engine.state, FocusState.idle);
      expect(engine.isIdle, isTrue);
      expect(engine.isRunning, isFalse);
      expect(engine.currentSession, isNull);
    });

    test('startSession creates session and transitions to running', () {
      final session = engine.startSession(targetMinutes: 25);

      expect(engine.state, FocusState.running);
      expect(engine.isRunning, isTrue);
      expect(engine.currentSession, isNotNull);
      expect(session.targetMinutes, 25);
      expect(session.isActive, isTrue);
      expect(engine.remainingSeconds, 25 * 60);
    });

    test('startSession with deepFocus flag', () {
      final session =
          engine.startSession(targetMinutes: 45, deepFocus: true);

      expect(session.deepFocus, isTrue);
      expect(session.targetMinutes, 45);
    });

    test('formattedTime shows correct format', () {
      engine.startSession(targetMinutes: 25);
      expect(engine.formattedTime, '25:00');
    });

    test('progress starts at 0', () {
      engine.startSession(targetMinutes: 25);
      expect(engine.progress, 0.0);
    });

    test('pauseSession transitions to paused', () {
      engine.startSession(targetMinutes: 25);
      engine.pauseSession();

      expect(engine.state, FocusState.paused);
      expect(engine.isPaused, isTrue);
      expect(engine.isRunning, isFalse);
    });

    test('resumeSession transitions back to running', () {
      engine.startSession(targetMinutes: 25);
      engine.pauseSession();
      engine.resumeSession();

      expect(engine.state, FocusState.running);
      expect(engine.isRunning, isTrue);
    });

    test('pauseSession does nothing when idle', () {
      engine.pauseSession();
      expect(engine.state, FocusState.idle);
    });

    test('resumeSession does nothing when running', () {
      engine.startSession(targetMinutes: 25);
      engine.resumeSession();
      expect(engine.state, FocusState.running);
    });

    test('endSessionEarly marks earlyExit', () {
      engine.startSession(targetMinutes: 25);
      final session = engine.endSessionEarly();

      expect(engine.state, FocusState.earlyExit);
      expect(session, isNotNull);
      expect(session!.earlyExit, isTrue);
      expect(session.completed, isFalse);
      expect(session.endTime, isNotNull);
    });

    test('reset returns to idle', () {
      engine.startSession(targetMinutes: 25);
      engine.reset();

      expect(engine.state, FocusState.idle);
      expect(engine.currentSession, isNull);
      expect(engine.remainingSeconds, 0);
    });

    test('getCompletedSession returns null when running', () {
      engine.startSession(targetMinutes: 25);
      expect(engine.getCompletedSession(), isNull);
    });

    test('getCompletedSession returns session after early exit', () {
      engine.startSession(targetMinutes: 25);
      engine.endSessionEarly();
      expect(engine.getCompletedSession(), isNotNull);
    });

    test('elapsedSeconds is 0 when just started', () {
      engine.startSession(targetMinutes: 1);
      expect(engine.elapsedSeconds, 0);
    });
  });
}
