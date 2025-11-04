import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'player_names_provider.g.dart';

class PlayerNamesState {
  final String leftPlayerName;
  final String rightPlayerName;

  const PlayerNamesState({
    required this.leftPlayerName,
    required this.rightPlayerName,
  });

  PlayerNamesState copyWith({String? leftPlayerName, String? rightPlayerName}) {
    return PlayerNamesState(
      leftPlayerName: leftPlayerName ?? this.leftPlayerName,
      rightPlayerName: rightPlayerName ?? this.rightPlayerName,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlayerNamesState &&
          runtimeType == other.runtimeType &&
          leftPlayerName == other.leftPlayerName &&
          rightPlayerName == other.rightPlayerName;

  @override
  int get hashCode => leftPlayerName.hashCode ^ rightPlayerName.hashCode;

  @override
  String toString() =>
      'PlayerNamesState(leftPlayerName: $leftPlayerName, rightPlayerName: $rightPlayerName)';
}

@riverpod
class PlayerNames extends _$PlayerNames {
  @override
  PlayerNamesState build() {
    return const PlayerNamesState(
      leftPlayerName: 'Player 1',
      rightPlayerName: 'Player 2',
    );
  }

  void updateLeftPlayerName(String name) {
    state = state.copyWith(leftPlayerName: name);
  }

  void updateRightPlayerName(String name) {
    state = state.copyWith(rightPlayerName: name);
  }

  void reset() {
    state = const PlayerNamesState(
      leftPlayerName: 'Player 1',
      rightPlayerName: 'Player 2',
    );
  }
}
