import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:victory/providers/turn_provider.dart';

part 'points_provider.g.dart';

class PointsState {
  final int playerOnePrimary;
  final int playerOneSecondary;
  final int playerTwoPrimary;
  final int playerTwoSecondary;
  final int playerOnePrimaryT1;
  final int playerOnePrimaryT2;
  final int playerOnePrimaryT3;
  final int playerOnePrimaryT4;
  final int playerOnePrimaryT5;
  final int playerOneSecondaryT1;
  final int playerOneSecondaryT2;
  final int playerOneSecondaryT3;
  final int playerOneSecondaryT4;
  final int playerOneSecondaryT5;
  final int playerTwoPrimaryT1;
  final int playerTwoPrimaryT2;
  final int playerTwoPrimaryT3;
  final int playerTwoPrimaryT4;
  final int playerTwoPrimaryT5;
  final int playerTwoSecondaryT1;
  final int playerTwoSecondaryT2;
  final int playerTwoSecondaryT3;
  final int playerTwoSecondaryT4;
  final int playerTwoSecondaryT5;
  final bool playerOneBattleReady;
  final bool playerTwoBattleReady;

  const PointsState({
    required this.playerOnePrimary,
    required this.playerOneSecondary,
    required this.playerTwoPrimary,
    required this.playerTwoSecondary,
    required this.playerOnePrimaryT1,
    required this.playerOnePrimaryT2,
    required this.playerOnePrimaryT3,
    required this.playerOnePrimaryT4,
    required this.playerOnePrimaryT5,
    required this.playerOneSecondaryT1,
    required this.playerOneSecondaryT2,
    required this.playerOneSecondaryT3,
    required this.playerOneSecondaryT4,
    required this.playerOneSecondaryT5,
    required this.playerTwoPrimaryT1,
    required this.playerTwoPrimaryT2,
    required this.playerTwoPrimaryT3,
    required this.playerTwoPrimaryT4,
    required this.playerTwoPrimaryT5,
    required this.playerTwoSecondaryT1,
    required this.playerTwoSecondaryT2,
    required this.playerTwoSecondaryT3,
    required this.playerTwoSecondaryT4,
    required this.playerTwoSecondaryT5,
    required this.playerOneBattleReady,
    required this.playerTwoBattleReady,
  });

  // Computed properties that combine all turn-specific points for total game score
  int get playerOnePoints =>
      playerOnePrimaryT1 +
      playerOnePrimaryT2 +
      playerOnePrimaryT3 +
      playerOnePrimaryT4 +
      playerOnePrimaryT5 +
      playerOneSecondaryT1 +
      playerOneSecondaryT2 +
      playerOneSecondaryT3 +
      playerOneSecondaryT4 +
      playerOneSecondaryT5 +
      (playerOneBattleReady ? 10 : 0);
  int get playerTwoPoints =>
      playerTwoPrimaryT1 +
      playerTwoPrimaryT2 +
      playerTwoPrimaryT3 +
      playerTwoPrimaryT4 +
      playerTwoPrimaryT5 +
      playerTwoSecondaryT1 +
      playerTwoSecondaryT2 +
      playerTwoSecondaryT3 +
      playerTwoSecondaryT4 +
      playerTwoSecondaryT5 +
      (playerTwoBattleReady ? 10 : 0);

  PointsState copyWith({
    int? playerOnePrimary,
    int? playerOneSecondary,
    int? playerTwoPrimary,
    int? playerTwoSecondary,
    int? playerOnePrimaryT1,
    int? playerOnePrimaryT2,
    int? playerOnePrimaryT3,
    int? playerOnePrimaryT4,
    int? playerOnePrimaryT5,
    int? playerOneSecondaryT1,
    int? playerOneSecondaryT2,
    int? playerOneSecondaryT3,
    int? playerOneSecondaryT4,
    int? playerOneSecondaryT5,
    int? playerTwoPrimaryT1,
    int? playerTwoPrimaryT2,
    int? playerTwoPrimaryT3,
    int? playerTwoPrimaryT4,
    int? playerTwoPrimaryT5,
    int? playerTwoSecondaryT1,
    int? playerTwoSecondaryT2,
    int? playerTwoSecondaryT3,
    int? playerTwoSecondaryT4,
    int? playerTwoSecondaryT5,
    bool? playerOneBattleReady,
    bool? playerTwoBattleReady,
  }) {
    return PointsState(
      playerOnePrimary: playerOnePrimary ?? this.playerOnePrimary,
      playerOneSecondary: playerOneSecondary ?? this.playerOneSecondary,
      playerTwoPrimary: playerTwoPrimary ?? this.playerTwoPrimary,
      playerTwoSecondary: playerTwoSecondary ?? this.playerTwoSecondary,
      playerOnePrimaryT1: playerOnePrimaryT1 ?? this.playerOnePrimaryT1,
      playerOnePrimaryT2: playerOnePrimaryT2 ?? this.playerOnePrimaryT2,
      playerOnePrimaryT3: playerOnePrimaryT3 ?? this.playerOnePrimaryT3,
      playerOnePrimaryT4: playerOnePrimaryT4 ?? this.playerOnePrimaryT4,
      playerOnePrimaryT5: playerOnePrimaryT5 ?? this.playerOnePrimaryT5,
      playerOneSecondaryT1: playerOneSecondaryT1 ?? this.playerOneSecondaryT1,
      playerOneSecondaryT2: playerOneSecondaryT2 ?? this.playerOneSecondaryT2,
      playerOneSecondaryT3: playerOneSecondaryT3 ?? this.playerOneSecondaryT3,
      playerOneSecondaryT4: playerOneSecondaryT4 ?? this.playerOneSecondaryT4,
      playerOneSecondaryT5: playerOneSecondaryT5 ?? this.playerOneSecondaryT5,
      playerTwoPrimaryT1: playerTwoPrimaryT1 ?? this.playerTwoPrimaryT1,
      playerTwoPrimaryT2: playerTwoPrimaryT2 ?? this.playerTwoPrimaryT2,
      playerTwoPrimaryT3: playerTwoPrimaryT3 ?? this.playerTwoPrimaryT3,
      playerTwoPrimaryT4: playerTwoPrimaryT4 ?? this.playerTwoPrimaryT4,
      playerTwoPrimaryT5: playerTwoPrimaryT5 ?? this.playerTwoPrimaryT5,
      playerTwoSecondaryT1: playerTwoSecondaryT1 ?? this.playerTwoSecondaryT1,
      playerTwoSecondaryT2: playerTwoSecondaryT2 ?? this.playerTwoSecondaryT2,
      playerTwoSecondaryT3: playerTwoSecondaryT3 ?? this.playerTwoSecondaryT3,
      playerTwoSecondaryT4: playerTwoSecondaryT4 ?? this.playerTwoSecondaryT4,
      playerTwoSecondaryT5: playerTwoSecondaryT5 ?? this.playerTwoSecondaryT5,
      playerOneBattleReady: playerOneBattleReady ?? this.playerOneBattleReady,
      playerTwoBattleReady: playerTwoBattleReady ?? this.playerTwoBattleReady,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PointsState &&
          runtimeType == other.runtimeType &&
          playerOnePrimary == other.playerOnePrimary &&
          playerOneSecondary == other.playerOneSecondary &&
          playerTwoPrimary == other.playerTwoPrimary &&
          playerTwoSecondary == other.playerTwoSecondary &&
          playerOnePrimaryT1 == other.playerOnePrimaryT1 &&
          playerOnePrimaryT2 == other.playerOnePrimaryT2 &&
          playerOnePrimaryT3 == other.playerOnePrimaryT3 &&
          playerOnePrimaryT4 == other.playerOnePrimaryT4 &&
          playerOnePrimaryT5 == other.playerOnePrimaryT5 &&
          playerOneSecondaryT1 == other.playerOneSecondaryT1 &&
          playerOneSecondaryT2 == other.playerOneSecondaryT2 &&
          playerOneSecondaryT3 == other.playerOneSecondaryT3 &&
          playerOneSecondaryT4 == other.playerOneSecondaryT4 &&
          playerOneSecondaryT5 == other.playerOneSecondaryT5 &&
          playerTwoPrimaryT1 == other.playerTwoPrimaryT1 &&
          playerTwoPrimaryT2 == other.playerTwoPrimaryT2 &&
          playerTwoPrimaryT3 == other.playerTwoPrimaryT3 &&
          playerTwoPrimaryT4 == other.playerTwoPrimaryT4 &&
          playerTwoPrimaryT5 == other.playerTwoPrimaryT5 &&
          playerTwoSecondaryT1 == other.playerTwoSecondaryT1 &&
          playerTwoSecondaryT2 == other.playerTwoSecondaryT2 &&
          playerTwoSecondaryT3 == other.playerTwoSecondaryT3 &&
          playerTwoSecondaryT4 == other.playerTwoSecondaryT4 &&
          playerTwoSecondaryT5 == other.playerTwoSecondaryT5 &&
          playerOneBattleReady == other.playerOneBattleReady &&
          playerTwoBattleReady == other.playerTwoBattleReady;

  @override
  int get hashCode => Object.hash(
    playerOnePrimary,
    playerOneSecondary,
    playerTwoPrimary,
    playerTwoSecondary,
    playerOnePrimaryT1,
    playerOnePrimaryT2,
    playerOnePrimaryT3,
    playerOnePrimaryT4,
    playerOnePrimaryT5,
    playerOneSecondaryT1,
    playerOneSecondaryT2,
    playerOneSecondaryT3,
    playerOneSecondaryT4,
    playerOneSecondaryT5,
    playerTwoPrimaryT1,
    playerTwoPrimaryT2,
    playerTwoPrimaryT3,
    playerTwoPrimaryT4,
    Object.hash(
      playerTwoPrimaryT5,
      playerTwoSecondaryT1,
      playerTwoSecondaryT2,
      playerTwoSecondaryT3,
      playerTwoSecondaryT4,
      playerTwoSecondaryT5,
      playerOneBattleReady,
      playerTwoBattleReady,
    ),
  );

  @override
  String toString() =>
      'PointsState(playerOnePoints: $playerOnePoints, playerTwoPoints: $playerTwoPoints, playerOnePrimary: $playerOnePrimary, playerOneSecondary: $playerOneSecondary, playerTwoPrimary: $playerTwoPrimary, playerTwoSecondary: $playerTwoSecondary)';
}

@Riverpod(keepAlive: true)
class Points extends _$Points {
  @override
  PointsState build() {
    return const PointsState(
      playerOnePrimary: 0,
      playerOneSecondary: 0,
      playerTwoPrimary: 0,
      playerTwoSecondary: 0,
      playerOnePrimaryT1: 0,
      playerOnePrimaryT2: 0,
      playerOnePrimaryT3: 0,
      playerOnePrimaryT4: 0,
      playerOnePrimaryT5: 0,
      playerOneSecondaryT1: 0,
      playerOneSecondaryT2: 0,
      playerOneSecondaryT3: 0,
      playerOneSecondaryT4: 0,
      playerOneSecondaryT5: 0,
      playerTwoPrimaryT1: 0,
      playerTwoPrimaryT2: 0,
      playerTwoPrimaryT3: 0,
      playerTwoPrimaryT4: 0,
      playerTwoPrimaryT5: 0,
      playerTwoSecondaryT1: 0,
      playerTwoSecondaryT2: 0,
      playerTwoSecondaryT3: 0,
      playerTwoSecondaryT4: 0,
      playerTwoSecondaryT5: 0,
      playerOneBattleReady: false,
      playerTwoBattleReady: false,
    );
  }

  // Primary points methods
  void updatePlayerOnePrimary(int points) {
    state = state.copyWith(playerOnePrimary: points);
  }

  void updatePlayerTwoPrimary(int points) {
    state = state.copyWith(playerTwoPrimary: points);
  }

  void incrementPlayerOnePrimary([int amount = 1]) {
    final turnState = ref.read(turnProvider);
    final currentTurn = turnState.number;

    state = state.copyWith(
      playerOnePrimary: state.playerOnePrimary + amount,
      playerOnePrimaryT1: currentTurn == 1
          ? state.playerOnePrimaryT1 + amount
          : state.playerOnePrimaryT1,
      playerOnePrimaryT2: currentTurn == 2
          ? state.playerOnePrimaryT2 + amount
          : state.playerOnePrimaryT2,
      playerOnePrimaryT3: currentTurn == 3
          ? state.playerOnePrimaryT3 + amount
          : state.playerOnePrimaryT3,
      playerOnePrimaryT4: currentTurn == 4
          ? state.playerOnePrimaryT4 + amount
          : state.playerOnePrimaryT4,
      playerOnePrimaryT5: currentTurn == 5
          ? state.playerOnePrimaryT5 + amount
          : state.playerOnePrimaryT5,
    );
  }

  void incrementPlayerTwoPrimary([int amount = 1]) {
    final turnState = ref.read(turnProvider);
    final currentTurn = turnState.number;

    state = state.copyWith(
      playerTwoPrimary: state.playerTwoPrimary + amount,
      playerTwoPrimaryT1: currentTurn == 1
          ? state.playerTwoPrimaryT1 + amount
          : state.playerTwoPrimaryT1,
      playerTwoPrimaryT2: currentTurn == 2
          ? state.playerTwoPrimaryT2 + amount
          : state.playerTwoPrimaryT2,
      playerTwoPrimaryT3: currentTurn == 3
          ? state.playerTwoPrimaryT3 + amount
          : state.playerTwoPrimaryT3,
      playerTwoPrimaryT4: currentTurn == 4
          ? state.playerTwoPrimaryT4 + amount
          : state.playerTwoPrimaryT4,
      playerTwoPrimaryT5: currentTurn == 5
          ? state.playerTwoPrimaryT5 + amount
          : state.playerTwoPrimaryT5,
    );
  }

  void decrementPlayerOnePrimary([int amount = 1]) {
    final turnState = ref.read(turnProvider);
    final currentTurn = turnState.number;
    final newPrimaryPoints = state.playerOnePrimary - amount;
    final newTurnPoints =
        (currentTurn == 1
            ? state.playerOnePrimaryT1
            : currentTurn == 2
            ? state.playerOnePrimaryT2
            : currentTurn == 3
            ? state.playerOnePrimaryT3
            : currentTurn == 4
            ? state.playerOnePrimaryT4
            : currentTurn == 5
            ? state.playerOnePrimaryT5
            : 0) -
        amount;

    state = state.copyWith(
      playerOnePrimary: newPrimaryPoints < 0 ? 0 : newPrimaryPoints,
      playerOnePrimaryT1: currentTurn == 1
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerOnePrimaryT1,
      playerOnePrimaryT2: currentTurn == 2
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerOnePrimaryT2,
      playerOnePrimaryT3: currentTurn == 3
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerOnePrimaryT3,
      playerOnePrimaryT4: currentTurn == 4
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerOnePrimaryT4,
      playerOnePrimaryT5: currentTurn == 5
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerOnePrimaryT5,
    );
  }

  void decrementPlayerTwoPrimary([int amount = 1]) {
    final turnState = ref.read(turnProvider);
    final currentTurn = turnState.number;
    final newPrimaryPoints = state.playerTwoPrimary - amount;
    final newTurnPoints =
        (currentTurn == 1
            ? state.playerTwoPrimaryT1
            : currentTurn == 2
            ? state.playerTwoPrimaryT2
            : currentTurn == 3
            ? state.playerTwoPrimaryT3
            : currentTurn == 4
            ? state.playerTwoPrimaryT4
            : currentTurn == 5
            ? state.playerTwoPrimaryT5
            : 0) -
        amount;

    state = state.copyWith(
      playerTwoPrimary: newPrimaryPoints < 0 ? 0 : newPrimaryPoints,
      playerTwoPrimaryT1: currentTurn == 1
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerTwoPrimaryT1,
      playerTwoPrimaryT2: currentTurn == 2
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerTwoPrimaryT2,
      playerTwoPrimaryT3: currentTurn == 3
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerTwoPrimaryT3,
      playerTwoPrimaryT4: currentTurn == 4
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerTwoPrimaryT4,
      playerTwoPrimaryT5: currentTurn == 5
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerTwoPrimaryT5,
    );
  }

  // Secondary points methods
  void updatePlayerOneSecondary(int points) {
    state = state.copyWith(playerOneSecondary: points);
  }

  void updatePlayerTwoSecondary(int points) {
    state = state.copyWith(playerTwoSecondary: points);
  }

  void incrementPlayerOneSecondary([int amount = 1]) {
    final turnState = ref.read(turnProvider);
    final currentTurn = turnState.number;

    state = state.copyWith(
      playerOneSecondary: state.playerOneSecondary + amount,
      playerOneSecondaryT1: currentTurn == 1
          ? state.playerOneSecondaryT1 + amount
          : state.playerOneSecondaryT1,
      playerOneSecondaryT2: currentTurn == 2
          ? state.playerOneSecondaryT2 + amount
          : state.playerOneSecondaryT2,
      playerOneSecondaryT3: currentTurn == 3
          ? state.playerOneSecondaryT3 + amount
          : state.playerOneSecondaryT3,
      playerOneSecondaryT4: currentTurn == 4
          ? state.playerOneSecondaryT4 + amount
          : state.playerOneSecondaryT4,
      playerOneSecondaryT5: currentTurn == 5
          ? state.playerOneSecondaryT5 + amount
          : state.playerOneSecondaryT5,
    );
  }

  void incrementPlayerTwoSecondary([int amount = 1]) {
    final turnState = ref.read(turnProvider);
    final currentTurn = turnState.number;

    state = state.copyWith(
      playerTwoSecondary: state.playerTwoSecondary + amount,
      playerTwoSecondaryT1: currentTurn == 1
          ? state.playerTwoSecondaryT1 + amount
          : state.playerTwoSecondaryT1,
      playerTwoSecondaryT2: currentTurn == 2
          ? state.playerTwoSecondaryT2 + amount
          : state.playerTwoSecondaryT2,
      playerTwoSecondaryT3: currentTurn == 3
          ? state.playerTwoSecondaryT3 + amount
          : state.playerTwoSecondaryT3,
      playerTwoSecondaryT4: currentTurn == 4
          ? state.playerTwoSecondaryT4 + amount
          : state.playerTwoSecondaryT4,
      playerTwoSecondaryT5: currentTurn == 5
          ? state.playerTwoSecondaryT5 + amount
          : state.playerTwoSecondaryT5,
    );
  }

  void decrementPlayerOneSecondary([int amount = 1]) {
    final turnState = ref.read(turnProvider);
    final currentTurn = turnState.number;
    final newSecondaryPoints = state.playerOneSecondary - amount;
    final newTurnPoints =
        (currentTurn == 1
            ? state.playerOneSecondaryT1
            : currentTurn == 2
            ? state.playerOneSecondaryT2
            : currentTurn == 3
            ? state.playerOneSecondaryT3
            : currentTurn == 4
            ? state.playerOneSecondaryT4
            : currentTurn == 5
            ? state.playerOneSecondaryT5
            : 0) -
        amount;

    state = state.copyWith(
      playerOneSecondary: newSecondaryPoints < 0 ? 0 : newSecondaryPoints,
      playerOneSecondaryT1: currentTurn == 1
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerOneSecondaryT1,
      playerOneSecondaryT2: currentTurn == 2
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerOneSecondaryT2,
      playerOneSecondaryT3: currentTurn == 3
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerOneSecondaryT3,
      playerOneSecondaryT4: currentTurn == 4
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerOneSecondaryT4,
      playerOneSecondaryT5: currentTurn == 5
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerOneSecondaryT5,
    );
  }

  void decrementPlayerTwoSecondary([int amount = 1]) {
    final turnState = ref.read(turnProvider);
    final currentTurn = turnState.number;
    final newSecondaryPoints = state.playerTwoSecondary - amount;
    final newTurnPoints =
        (currentTurn == 1
            ? state.playerTwoSecondaryT1
            : currentTurn == 2
            ? state.playerTwoSecondaryT2
            : currentTurn == 3
            ? state.playerTwoSecondaryT3
            : currentTurn == 4
            ? state.playerTwoSecondaryT4
            : currentTurn == 5
            ? state.playerTwoSecondaryT5
            : 0) -
        amount;

    state = state.copyWith(
      playerTwoSecondary: newSecondaryPoints < 0 ? 0 : newSecondaryPoints,
      playerTwoSecondaryT1: currentTurn == 1
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerTwoSecondaryT1,
      playerTwoSecondaryT2: currentTurn == 2
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerTwoSecondaryT2,
      playerTwoSecondaryT3: currentTurn == 3
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerTwoSecondaryT3,
      playerTwoSecondaryT4: currentTurn == 4
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerTwoSecondaryT4,
      playerTwoSecondaryT5: currentTurn == 5
          ? (newTurnPoints < 0 ? 0 : newTurnPoints)
          : state.playerTwoSecondaryT5,
    );
  }

  void clearMainPoints() {
    state = state.copyWith(
      playerOnePrimary: 0,
      playerOneSecondary: 0,
      playerTwoPrimary: 0,
      playerTwoSecondary: 0,
    );
  }

  // Battle Ready methods
  void togglePlayerOneBattleReady() {
    state = state.copyWith(playerOneBattleReady: !state.playerOneBattleReady);
  }

  void togglePlayerTwoBattleReady() {
    state = state.copyWith(playerTwoBattleReady: !state.playerTwoBattleReady);
  }

  void setPlayerOneBattleReady(bool value) {
    state = state.copyWith(playerOneBattleReady: value);
  }

  void setPlayerTwoBattleReady(bool value) {
    state = state.copyWith(playerTwoBattleReady: value);
  }

  void reset() {
    state = const PointsState(
      playerOnePrimary: 0,
      playerOneSecondary: 0,
      playerTwoPrimary: 0,
      playerTwoSecondary: 0,
      playerOnePrimaryT1: 0,
      playerOnePrimaryT2: 0,
      playerOnePrimaryT3: 0,
      playerOnePrimaryT4: 0,
      playerOnePrimaryT5: 0,
      playerOneSecondaryT1: 0,
      playerOneSecondaryT2: 0,
      playerOneSecondaryT3: 0,
      playerOneSecondaryT4: 0,
      playerOneSecondaryT5: 0,
      playerTwoPrimaryT1: 0,
      playerTwoPrimaryT2: 0,
      playerTwoPrimaryT3: 0,
      playerTwoPrimaryT4: 0,
      playerTwoPrimaryT5: 0,
      playerTwoSecondaryT1: 0,
      playerTwoSecondaryT2: 0,
      playerTwoSecondaryT3: 0,
      playerTwoSecondaryT4: 0,
      playerTwoSecondaryT5: 0,
      playerOneBattleReady: false,
      playerTwoBattleReady: false,
    );
  }
}
