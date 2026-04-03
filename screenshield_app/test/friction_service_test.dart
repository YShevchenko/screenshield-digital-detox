import 'package:flutter_test/flutter_test.dart';
import 'package:screenshield/domain/models/friction_task.dart';
import 'package:screenshield/domain/services/friction_service.dart';

void main() {
  late FrictionService service;

  setUp(() {
    service = FrictionService();
  });

  group('FrictionService - Math', () {
    test('generates a math problem with correct answer', () {
      final problem = service.generateMathProblem();

      expect(problem.operand1, greaterThan(0));
      expect(problem.operand2, greaterThan(0));
      expect(problem.operator, isIn(['+', '-', 'x']));

      int expectedAnswer;
      switch (problem.operator) {
        case '+':
          expectedAnswer = problem.operand1 + problem.operand2;
          break;
        case '-':
          expectedAnswer = problem.operand1 - problem.operand2;
          break;
        case 'x':
          expectedAnswer = problem.operand1 * problem.operand2;
          break;
        default:
          expectedAnswer = 0;
      }
      expect(problem.answer, expectedAnswer);
    });

    test('generates varied problems', () {
      final problems = List.generate(20, (_) => service.generateMathProblem());
      final uniqueQuestions =
          problems.map((p) => p.questionText).toSet();
      // Highly unlikely all 20 are the same
      expect(uniqueQuestions.length, greaterThan(1));
    });

    test('validateMathAnswer returns true for correct answer', () {
      final problem = service.generateMathProblem();
      expect(
        service.validateMathAnswer(problem, problem.answer.toString()),
        isTrue,
      );
    });

    test('validateMathAnswer returns false for wrong answer', () {
      final problem = service.generateMathProblem();
      expect(
        service.validateMathAnswer(problem, '0'),
        isFalse,
      );
    });

    test('validateMathAnswer handles non-numeric input', () {
      final problem = service.generateMathProblem();
      expect(service.validateMathAnswer(problem, 'abc'), isFalse);
      expect(service.validateMathAnswer(problem, ''), isFalse);
    });

    test('validateMathAnswer trims whitespace', () {
      final problem = service.generateMathProblem();
      expect(
        service.validateMathAnswer(problem, '  ${problem.answer}  '),
        isTrue,
      );
    });

    test('subtraction always yields positive result', () {
      for (int i = 0; i < 50; i++) {
        final problem = service.generateMathProblem();
        if (problem.operator == '-') {
          expect(problem.answer, greaterThanOrEqualTo(0));
        }
      }
    });
  });

  group('FrictionService - Typing', () {
    test('getTypingPassage returns non-empty string', () {
      final passage = service.getTypingPassage();
      expect(passage.isNotEmpty, isTrue);
    });

    test('getTypingPassage returns 100+ char passages', () {
      // Check a sample to be sure
      for (int i = 0; i < 10; i++) {
        final passage = service.getTypingPassage();
        expect(passage.length, greaterThanOrEqualTo(100));
      }
    });

    test('calculateTypingAccuracy returns 100 for perfect match', () {
      const text = 'Hello, World!';
      expect(service.calculateTypingAccuracy(text, text), 100.0);
    });

    test('calculateTypingAccuracy returns 0 for empty typed', () {
      expect(service.calculateTypingAccuracy('Hello', ''), 0.0);
    });

    test('calculateTypingAccuracy returns 0 for empty original', () {
      expect(service.calculateTypingAccuracy('', 'Hello'), 0.0);
    });

    test('calculateTypingAccuracy handles partial match', () {
      const original = 'Hello, World!';
      const typed = 'Hello, Wxxxx!';
      final accuracy = service.calculateTypingAccuracy(original, typed);
      expect(accuracy, greaterThan(0));
      expect(accuracy, lessThan(100));
    });

    test('validateTyping returns true for exact match', () {
      const text = 'The quick brown fox.';
      expect(service.validateTyping(text, text), isTrue);
    });

    test('validateTyping trims whitespace', () {
      const text = 'Hello';
      expect(service.validateTyping(text, '  Hello  '), isTrue);
    });

    test('validateTyping returns false for mismatch', () {
      expect(service.validateTyping('Hello', 'Hella'), isFalse);
    });
  });

  group('FrictionService - Tasks', () {
    test('getAllFrictionTasks returns 3 tasks', () {
      final tasks = service.getAllFrictionTasks();
      expect(tasks.length, 3);
    });

    test('getFreeFrictionTasks returns patience (30s wait) per FR-032', () {
      final tasks = service.getFreeFrictionTasks();
      expect(tasks.length, 1);
      expect(tasks.first.type, FrictionTaskType.patience);
    });
  });
}
