import 'dart:math';
import '../models/friction_task.dart';

class FrictionService {
  final _random = Random();

  /// Generate a random math problem (two-digit multiplication, addition, or subtraction).
  MathProblem generateMathProblem() {
    final operators = ['+', '-', 'x'];
    final op = operators[_random.nextInt(operators.length)];

    int a, b, answer;

    switch (op) {
      case 'x':
        a = _random.nextInt(40) + 11; // 11-50
        b = _random.nextInt(9) + 2; // 2-10
        answer = a * b;
        break;
      case '+':
        a = _random.nextInt(900) + 100; // 100-999
        b = _random.nextInt(900) + 100; // 100-999
        answer = a + b;
        break;
      case '-':
        a = _random.nextInt(900) + 100; // 100-999
        b = _random.nextInt(a - 1) + 1; // 1 to a-1 (positive result)
        answer = a - b;
        break;
      default:
        a = 0;
        b = 0;
        answer = 0;
    }

    return MathProblem(
      operand1: a,
      operand2: b,
      operator: op,
      answer: answer,
    );
  }

  /// Validate math answer
  bool validateMathAnswer(MathProblem problem, String userAnswer) {
    final parsed = int.tryParse(userAnswer.trim());
    if (parsed == null) return false;
    return parsed == problem.answer;
  }

  /// Get a long quote for typing challenge (100+ characters).
  String getTypingPassage() {
    const passages = [
      'Deep work is the ability to focus without distraction on a cognitively demanding task. It is a skill that allows you to quickly master complicated information and produce better results in less time.',
      'The successful warrior is the average man, with laser-like focus. Concentrate all your thoughts upon the work at hand. The sun\'s rays do not burn until brought to a focus.',
      'Starve your distractions, feed your focus. In an increasingly distracted world, the capacity for deep work is becoming both rare and valuable.',
      'You do not rise to the level of your goals. You fall to the level of your systems. Atomic habits create remarkable results through tiny changes repeated daily.',
      'The secret of change is to focus all of your energy not on fighting the old, but on building the new. Your focus determines your reality.',
      'It is during our darkest moments that we must focus to see the light. Where focus goes, energy flows. Be productive instead of merely busy.',
      'Discipline is the bridge between goals and accomplishment. Success is the sum of small efforts, repeated day in and day out without exception.',
      'Almost everything will work again if you unplug it for a few minutes, including you. Disconnect to reconnect with what truly matters in life.',
      'What information consumes is rather obvious: it consumes the attention of its recipients. A wealth of information creates a poverty of attention.',
      'The mind is everything. What you think you become. Do not dwell in the past, do not dream of the future, concentrate the mind on the present moment.',
      'How we spend our days is, of course, how we spend our lives. There is never enough time to do everything, but there is always enough time to do the most important thing.',
      'An addiction to distraction is the end of creative production. Control your screen time, or your screen time will control you forever.',
    ];
    return passages[_random.nextInt(passages.length)];
  }

  /// Calculate typing accuracy (percentage match).
  double calculateTypingAccuracy(String original, String typed) {
    if (typed.isEmpty) return 0.0;
    if (original.isEmpty) return 0.0;

    int matchCount = 0;
    final maxLen =
        typed.length < original.length ? typed.length : original.length;

    for (int i = 0; i < maxLen; i++) {
      if (typed[i] == original[i]) {
        matchCount++;
      }
    }

    return (matchCount / original.length * 100).clamp(0.0, 100.0);
  }

  /// Check if typing matches exactly (allowing minor whitespace).
  bool validateTyping(String original, String typed) {
    return typed.trim() == original.trim();
  }

  /// Get all friction task types.
  List<FrictionTask> getAllFrictionTasks() {
    return FrictionTaskType.values
        .map((type) => FrictionTask(type: type))
        .toList();
  }

  /// Get free tier friction tasks (30-second wait timer per FR-032).
  List<FrictionTask> getFreeFrictionTasks() {
    return [const FrictionTask(type: FrictionTaskType.patience)];
  }
}
