import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'player_names_provider.g.dart';

class PlayerNamesState {
  final String playerOneName;
  final String playerTwoName;

  const PlayerNamesState({
    required this.playerOneName,
    required this.playerTwoName,
  });

  PlayerNamesState copyWith({String? playerOneName, String? playerTwoName}) {
    return PlayerNamesState(
      playerOneName: playerOneName ?? this.playerOneName,
      playerTwoName: playerTwoName ?? this.playerTwoName,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlayerNamesState &&
          runtimeType == other.runtimeType &&
          playerOneName == other.playerOneName &&
          playerTwoName == other.playerTwoName;

  @override
  int get hashCode => playerOneName.hashCode ^ playerTwoName.hashCode;

  @override
  String toString() =>
      'PlayerNamesState(playerOneName: $playerOneName, playerTwoName: $playerTwoName)';
}

@riverpod
class PlayerNames extends _$PlayerNames {
  @override
  PlayerNamesState build() {
    return const PlayerNamesState(
      playerOneName: 'Player One',
      playerTwoName: 'Player Two',
    );
  }

  void updateLeftPlayerName(String name) {
    state = state.copyWith(playerOneName: name);
  }

  void updateRightPlayerName(String name) {
    state = state.copyWith(playerTwoName: name);
  }

  void reset() {
    state = const PlayerNamesState(
      playerOneName: 'Player One',
      playerTwoName: 'Player Two',
    );
  }
}
