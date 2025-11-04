enum TurnPhase { top, bottom }

class TurnState {
  final int number;
  final TurnPhase phase;

  const TurnState({required this.number, required this.phase});

  TurnState copyWith({int? number, TurnPhase? phase}) {
    return TurnState(number: number ?? this.number, phase: phase ?? this.phase);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TurnState &&
          runtimeType == other.runtimeType &&
          number == other.number &&
          phase == other.phase;

  @override
  int get hashCode => number.hashCode ^ phase.hashCode;

  @override
  String toString() => 'TurnState(number: $number, phase: $phase)';
}
