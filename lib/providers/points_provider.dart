import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'points_provider.g.dart';

class PointsState {
  final int leftPoints;
  final int rightPoints;

  const PointsState({required this.leftPoints, required this.rightPoints});

  PointsState copyWith({int? leftPoints, int? rightPoints}) {
    return PointsState(
      leftPoints: leftPoints ?? this.leftPoints,
      rightPoints: rightPoints ?? this.rightPoints,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PointsState &&
          runtimeType == other.runtimeType &&
          leftPoints == other.leftPoints &&
          rightPoints == other.rightPoints;

  @override
  int get hashCode => leftPoints.hashCode ^ rightPoints.hashCode;

  @override
  String toString() =>
      'PointsState(leftPoints: $leftPoints, rightPoints: $rightPoints)';
}

@riverpod
class Points extends _$Points {
  @override
  PointsState build() {
    return const PointsState(leftPoints: 0, rightPoints: 0);
  }

  void updateLeftPoints(int points) {
    state = state.copyWith(leftPoints: points);
  }

  void updateRightPoints(int points) {
    state = state.copyWith(rightPoints: points);
  }

  void incrementLeftPoints([int amount = 1]) {
    state = state.copyWith(leftPoints: state.leftPoints + amount);
  }

  void incrementRightPoints([int amount = 1]) {
    state = state.copyWith(rightPoints: state.rightPoints + amount);
  }

  void decrementLeftPoints([int amount = 1]) {
    final newPoints = state.leftPoints - amount;
    state = state.copyWith(leftPoints: newPoints < 0 ? 0 : newPoints);
  }

  void decrementRightPoints([int amount = 1]) {
    final newPoints = state.rightPoints - amount;
    state = state.copyWith(rightPoints: newPoints < 0 ? 0 : newPoints);
  }

  void reset() {
    state = const PointsState(leftPoints: 0, rightPoints: 0);
  }
}
