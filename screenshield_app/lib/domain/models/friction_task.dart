enum FrictionTaskType {
  math,
  typing,
  patience,
}

class FrictionTask {
  final FrictionTaskType type;
  final bool isCompleted;

  const FrictionTask({
    required this.type,
    this.isCompleted = false,
  });

  FrictionTask copyWith({
    FrictionTaskType? type,
    bool? isCompleted,
  }) {
    return FrictionTask(
      type: type ?? this.type,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  String get displayName {
    switch (type) {
      case FrictionTaskType.math:
        return 'Math Challenge';
      case FrictionTaskType.typing:
        return 'Typing Challenge';
      case FrictionTaskType.patience:
        return 'Patience Challenge';
    }
  }

  String get iconName {
    switch (type) {
      case FrictionTaskType.math:
        return 'calculate';
      case FrictionTaskType.typing:
        return 'keyboard';
      case FrictionTaskType.patience:
        return 'hourglass_empty';
    }
  }
}

class MathProblem {
  final int operand1;
  final int operand2;
  final String operator;
  final int answer;

  const MathProblem({
    required this.operand1,
    required this.operand2,
    required this.operator,
    required this.answer,
  });

  String get questionText => '$operand1 $operator $operand2 = ?';
}
