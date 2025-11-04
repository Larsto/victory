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
      title: 'Victory Points - Warhammer 40K',
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFDC143C), // Crimson red
          secondary: Color(0xFFFFD700), // Gold
          surface: Color(0xFF1A1A1A), // Deep black
          onPrimary: Colors.white,
          onSecondary: Colors.black,
          onSurface: Color(0xFFE0E0E0),
        ),
        scaffoldBackgroundColor: const Color(0xFF0D0D0D),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A1A1A),
          foregroundColor: Color(0xFFE0E0E0),
          elevation: 4,
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: Color(0xFFDC143C),
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
          headlineMedium: TextStyle(
            color: Color(0xFFFFD700),
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
          headlineSmall: TextStyle(
            color: Color(0xFFE0E0E0),
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
          ),
          titleMedium: TextStyle(
            color: Color(0xFFE0E0E0),
            fontWeight: FontWeight.w500,
            letterSpacing: 0.8,
          ),
        ),
      ),
      home: const VictoryView(title: 'VICTORY POINTS'),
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
        backgroundColor: const Color(0xFF1A1A1A),
        title: Text(
          title,
          style: const TextStyle(
            color: Color(0xFFDC143C),
            fontWeight: FontWeight.bold,
            letterSpacing: 2.0,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(turnProvider.notifier).reset();
              ref.read(pointsProvider.notifier).reset();
            },
            icon: const Icon(Icons.refresh, color: Color(0xFFFFD700)),
            tooltip: 'Purge and Reset',
          ),
        ],
        elevation: 8,
        shadowColor: const Color(0xFFDC143C).withOpacity(0.3),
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
                              color: const Color(0xFFFFD700),
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(
                                  color: const Color(
                                    0xFFFFD700,
                                  ).withOpacity(0.5),
                                  blurRadius: 15.0,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                      ),
                    )
                  else ...[
                    // Show normal turn info when not turn 6
                    Text(
                      'BATTLE ROUND ${turnState.number}',
                      style: Theme.of(context).textTheme.headlineLarge
                          ?.copyWith(
                            shadows: [
                              Shadow(
                                color: const Color(0xFFDC143C).withOpacity(0.5),
                                blurRadius: 10.0,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                    ),
                    Text(
                      '${turnState.phase == TurnPhase.top ? "TOP" : "BOTTOM"} PHASE',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: const Color(0xFFFFD700),
                            shadows: [
                              Shadow(
                                color: const Color(0xFFFFD700).withOpacity(0.3),
                                blurRadius: 5.0,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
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
                leftHeaderText: 'PRIMARY',
                primaryPoints: pointsState.playerOnePrimary,
                rightHeaderText: 'SECONDARY',
                secondaryPoints: pointsState.playerOneSecondary,
              ),
              const SizedBox(height: 16),
              PlayerComponent(
                topPlayer: false,
                isPlayerSelected: turnState.phase == TurnPhase.bottom,
                leftHeaderText: 'PRIMARY',
                primaryPoints: pointsState.playerTwoPrimary,
                rightHeaderText: 'SECONDARY',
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
            ? 'Begin New Campaign'
            : 'Advance Phase',
        backgroundColor: const Color(0xFFDC143C),
        foregroundColor: Colors.white,
        elevation: 8,
        label: Text(
          (turnState.number == 6 && turnState.phase == TurnPhase.top)
              ? 'End Game'
              : 'ADVANCE',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        icon: Icon(
          (turnState.number == 6 && turnState.phase == TurnPhase.top)
              ? Icons.restart_alt
              : Icons.arrow_forward,
        ),
      ),
    );
  }
}
