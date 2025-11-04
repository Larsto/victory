import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:victory/components/player.dart';
import 'package:victory/components/points.dart';
import 'package:victory/components/turn.dart';
import 'package:victory/providers/points_provider.dart';
import 'package:victory/providers/turn_provider.dart';
import 'package:victory/models/turn_state.dart';

class VictoryApp extends StatelessWidget {
  const VictoryApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Victory App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const VictoryView(title: 'Victory'),
    );
  }
}

class VictoryView extends ConsumerWidget {
  const VictoryView({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final turnState = ref.watch(turnProvider);
    final pointsState = ref.watch(pointsProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
        actions: [
          IconButton(
            onPressed: () => ref.read(turnProvider.notifier).reset(),
            icon: const Icon(Icons.refresh),
            tooltip: 'Reset Game',
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: <Widget>[
            Column(
              children: [
                Text(
                  'Turn ${turnState.number}',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                Text(
                  '${turnState.phase == TurnPhase.top ? "Top" : "Bottom"} Phase',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            PointsComponent(),
            PlayerComponent(
              topPlayer: true,
              isPlayerSelected: turnState.phase == TurnPhase.top,
              leftHeaderText: 'Primary',
              primaryPoints: pointsState.playerOnePrimary,
              rightHeaderText: 'Secondary',
              secondaryPoints: pointsState.playerOneSecondary,
            ),
            PlayerComponent(
              topPlayer: false,
              isPlayerSelected: turnState.phase == TurnPhase.bottom,
              leftHeaderText: 'Primary',
              primaryPoints: pointsState.playerTwoPrimary,
              rightHeaderText: 'Secondary',
              secondaryPoints: pointsState.playerTwoSecondary,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed:
            (turnState.number == 5 && turnState.phase == TurnPhase.bottom)
            ? () => ref.read(turnProvider.notifier).reset()
            : () => ref.read(turnProvider.notifier).togglePhase(),
        tooltip: (turnState.number == 5 && turnState.phase == TurnPhase.bottom)
            ? 'Reset Game'
            : 'Toggle Phase',
        label: Text(
          (turnState.number == 5 && turnState.phase == TurnPhase.bottom)
              ? 'End Game'
              : 'Next Turn',
        ),
      ),
    );
  }
}
