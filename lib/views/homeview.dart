import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:victory/components/player.dart';
import 'package:victory/components/points.dart';
import 'package:victory/providers/points_provider.dart';
import 'package:victory/providers/turn_provider.dart';
import 'package:victory/providers/player_names_provider.dart';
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
    final playerNamesState = ref.watch(playerNamesProvider);

    // Determine winner when game is over
    String getWinnerMessage() {
      if (turnState.number == 6 && turnState.phase == TurnPhase.top) {
        if (pointsState.playerOnePoints > pointsState.playerTwoPoints) {
          return '${playerNamesState.leftPlayerName} is Victorious!';
        } else if (pointsState.playerTwoPoints > pointsState.playerOnePoints) {
          return '${playerNamesState.rightPlayerName} is Victorious!';
        } else {
          return 'It\'s a Tie!';
        }
      }
      return '';
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(turnProvider.notifier).reset();
              ref.read(pointsProvider.notifier).reset();
            },
            icon: const Icon(Icons.refresh),
            tooltip: 'Reset Game',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            children: <Widget>[
              Column(
                children: [
                  if (turnState.number == 6)
                    // Show winner message when it's turn 6
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        getWinnerMessage(),
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    )
                  else ...[
                    // Show normal turn info when not turn 6
                    Text(
                      'Turn ${turnState.number}',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                    Text(
                      '${turnState.phase == TurnPhase.top ? "Top" : "Bottom"} Phase',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              PointsComponent(),
              const SizedBox(height: 16),
              PlayerComponent(
                topPlayer: true,
                isPlayerSelected: turnState.phase == TurnPhase.top,
                leftHeaderText: 'Primary',
                primaryPoints: pointsState.playerOnePrimary,
                rightHeaderText: 'Secondary',
                secondaryPoints: pointsState.playerOneSecondary,
              ),
              const SizedBox(height: 16),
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
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: (turnState.number == 6 && turnState.phase == TurnPhase.top)
            ? () {
                ref.read(turnProvider.notifier).reset();
                ref.read(pointsProvider.notifier).reset();
              }
            : () => ref.read(turnProvider.notifier).togglePhase(),
        tooltip: (turnState.number == 6 && turnState.phase == TurnPhase.top)
            ? 'Reset Game'
            : 'Toggle Phase',
        label: Text(
          (turnState.number == 6 && turnState.phase == TurnPhase.top)
              ? 'End Game'
              : 'Next Turn',
        ),
      ),
    );
  }
}
