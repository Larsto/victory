import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:victory/components/player.dart';
import 'package:victory/components/points.dart';
import 'package:victory/components/turn_display.dart';
import 'package:victory/providers/points_provider.dart';
import 'package:victory/providers/turn_provider.dart';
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

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        toolbarHeight: 50, // Reduced height for smaller screens
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontWeight: FontWeight.bold,
            fontSize: 18, // Smaller font size
            letterSpacing: AppMetrics.letterSpacingLoose,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(turnProvider.notifier).reset();
              ref.read(pointsProvider.notifier).reset();
            },
            icon: const Icon(
              Icons.refresh,
              color: AppColors.secondary,
              size: 20,
            ),
            tooltip: 'Reset',
          ),
        ],
        elevation: AppMetrics.elevationHigh,
        shadowColor: AppColors.grayOverlayMedium,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppMetrics.paddingSmall),
          child: Column(
            children: <Widget>[
              const TurnDisplayComponent(),
              const SizedBox(height: AppMetrics.spacingSmall),
              PointsComponent(),
              const SizedBox(height: AppMetrics.spacingSmall),
              PlayerComponent(
                topPlayer: true,
                isPlayerSelected:
                    turnState.number < AppMetrics.maxTurns &&
                    turnState.phase == TurnPhase.top,
                leftHeaderText: 'PRIMARY POINTS',
                primaryPoints: pointsState.playerOnePrimary,
                rightHeaderText: 'SECONDARY POINTS',
                secondaryPoints: pointsState.playerOneSecondary,
              ),
              const SizedBox(height: AppMetrics.spacingSmall),
              PlayerComponent(
                topPlayer: false,
                isPlayerSelected:
                    turnState.number < AppMetrics.maxTurns &&
                    turnState.phase == TurnPhase.bottom,
                leftHeaderText: 'PRIMARY POINTS',
                primaryPoints: pointsState.playerTwoPrimary,
                rightHeaderText: 'TACTICS POINTS',
                secondaryPoints: pointsState.playerTwoSecondary,
              ),
              const SizedBox(
                height: 80,
              ), // Add space for floating action button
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
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap, // More compact
        label: Text(
          (turnState.number == AppMetrics.maxTurns &&
                  turnState.phase == TurnPhase.top)
              ? 'END GAME'
              : 'NEXT TURN',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12, // Smaller font
            letterSpacing: AppMetrics.letterSpacingLoose,
          ),
        ),
        icon: Icon(
          (turnState.number == AppMetrics.maxTurns &&
                  turnState.phase == TurnPhase.top)
              ? Icons.restart_alt
              : Icons.arrow_forward,
          size: 18, // Smaller icon
        ),
      ),
    );
  }
}
