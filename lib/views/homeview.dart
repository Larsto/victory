import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:victory/components/player.dart';
import 'package:victory/components/points.dart';
import 'package:victory/providers/points_provider.dart';
import 'package:victory/providers/turn_provider.dart';
import 'package:victory/providers/player_names_provider.dart';
import 'package:victory/models/turn_state.dart';
import 'package:victory/constants/colors.dart';
import 'package:victory/constants/metrics.dart';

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
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.surface,
          onPrimary: AppColors.white,
          onSecondary: AppColors.black,
          onSurface: AppColors.textPrimary,
        ),
        scaffoldBackgroundColor: AppColors.backgroundDark,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.textPrimary,
          elevation: AppMetrics.elevationLow,
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
            letterSpacing: AppMetrics.letterSpacingXLoose,
          ),
          headlineMedium: TextStyle(
            color: AppColors.secondary,
            fontWeight: FontWeight.bold,
            letterSpacing: AppMetrics.letterSpacingLoose,
          ),
          headlineSmall: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            letterSpacing: AppMetrics.letterSpacingNormal,
          ),
          titleMedium: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
            letterSpacing: AppMetrics.letterSpacingTight,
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
      if (turnState.number == AppMetrics.maxTurns &&
          turnState.phase == TurnPhase.top) {
        if (pointsState.playerOnePoints > pointsState.playerTwoPoints) {
          return '${playerNamesState.playerOneName} is VICTORIOUS!';
        } else if (pointsState.playerTwoPoints > pointsState.playerOnePoints) {
          return '${playerNamesState.playerTwoName} is VICTORIOUS!';
        } else {
          return 'HONORABLE TIE!';
        }
      }
      return '';
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontWeight: FontWeight.bold,
            letterSpacing: AppMetrics.letterSpacingHuge,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(turnProvider.notifier).reset();
              ref.read(pointsProvider.notifier).reset();
            },
            icon: const Icon(Icons.refresh, color: AppColors.secondary),
            tooltip: 'Purge and Reset',
          ),
        ],
        elevation: AppMetrics.elevationHigh,
        shadowColor: AppColors.grayOverlayMedium,
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppMetrics.paddingLarge),
        child: Center(
          child: Column(
            children: <Widget>[
              Column(
                children: [
                  if (turnState.number == AppMetrics.maxTurns)
                    // Show winner message when it's turn 6
                    Padding(
                      padding: const EdgeInsets.all(AppMetrics.paddingLarge),
                      child: Text(
                        getWinnerMessage(),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineLarge
                            ?.copyWith(
                              color: Colors.red,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              letterSpacing: AppMetrics.letterSpacingLoose,
                              shadows: [
                                Shadow(
                                  color: AppColors.overlayMedium,
                                  blurRadius: AppMetrics.blurRadiusLarge,
                                  offset: const Offset(
                                    0,
                                    AppMetrics.offsetMedium,
                                  ),
                                ),
                              ],
                            ),
                      ),
                    )
                  else ...[
                    // Show normal turn info when not turn 6
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'TURN',
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(
                                shadows: [
                                  Shadow(
                                    color: AppColors.grayOverlayMedium,
                                    blurRadius: AppMetrics.blurRadiusXXLarge,
                                    offset: const Offset(
                                      0,
                                      AppMetrics.offsetMedium,
                                    ),
                                  ),
                                ],
                              ),
                        ),
                        const SizedBox(width: AppMetrics.spacingMedium),
                        Text(
                          '${turnState.number}',
                          style: Theme.of(context).textTheme.headlineLarge
                              ?.copyWith(
                                fontSize: 64,
                                fontWeight: FontWeight.w900,
                                shadows: [
                                  Shadow(
                                    color: AppColors.grayOverlayMedium,
                                    blurRadius: AppMetrics.blurRadiusXXLarge,
                                    offset: const Offset(
                                      0,
                                      AppMetrics.offsetMedium,
                                    ),
                                  ),
                                ],
                              ),
                        ),
                      ],
                    ),
                    Text(
                      '${turnState.phase == TurnPhase.top ? "TOP" : "BOTTOM"} PHASE',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: AppColors.secondary,
                            shadows: [
                              Shadow(
                                color: AppColors.grayOverlayLight,
                                blurRadius: AppMetrics.blurRadiusLarge,
                                offset: const Offset(0, AppMetrics.offsetSmall),
                              ),
                            ],
                          ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppMetrics.spacingLarge),
              PointsComponent(),
              const SizedBox(height: AppMetrics.spacingLarge),
              PlayerComponent(
                topPlayer: true,
                isPlayerSelected:
                    turnState.number < AppMetrics.maxTurns &&
                    turnState.phase == TurnPhase.top,
                leftHeaderText: 'PRIMARY',
                primaryPoints: pointsState.playerOnePrimary,
                rightHeaderText: 'SECONDARY',
                secondaryPoints: pointsState.playerOneSecondary,
              ),
              const SizedBox(height: AppMetrics.spacingLarge),
              PlayerComponent(
                topPlayer: false,
                isPlayerSelected:
                    turnState.number < AppMetrics.maxTurns &&
                    turnState.phase == TurnPhase.bottom,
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
        onPressed:
            (turnState.number == AppMetrics.maxTurns &&
                turnState.phase == TurnPhase.top)
            ? () {
                ref.read(turnProvider.notifier).reset();
                ref.read(pointsProvider.notifier).reset();
              }
            : () {
                ref.read(pointsProvider.notifier).clearMainPoints();
                ref.read(turnProvider.notifier).togglePhase();
              },
        tooltip:
            (turnState.number == AppMetrics.maxTurns &&
                turnState.phase == TurnPhase.top)
            ? 'Begin New Campaign'
            : 'Advance Phase',
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: AppMetrics.elevationHigh,
        label: Text(
          (turnState.number == AppMetrics.maxTurns &&
                  turnState.phase == TurnPhase.top)
              ? 'END GAME'
              : 'NEXT TURN',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: AppMetrics.letterSpacingXLoose,
          ),
        ),
        icon: Icon(
          (turnState.number == AppMetrics.maxTurns &&
                  turnState.phase == TurnPhase.top)
              ? Icons.restart_alt
              : Icons.arrow_forward,
        ),
      ),
    );
  }
}
