import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:victory/models/turn_state.dart';

part 'turn_provider.g.dart';

@riverpod
class Turn extends _$Turn {
  @override
  TurnState build() {
    return const TurnState(number: 1, phase: TurnPhase.top);
  }

  void togglePhase() {
    if (state.phase == TurnPhase.top) {
      // Change to bottom phase
      state = state.copyWith(phase: TurnPhase.bottom);
    } else {
      // Change to top phase and increment turn number (max 6)
      final nextTurnNumber = state.number < 6 ? state.number + 1 : 6;
      state = state.copyWith(phase: TurnPhase.top, number: nextTurnNumber);
    }
  }

  void reset() {
    state = const TurnState(number: 1, phase: TurnPhase.top);
  }
}
