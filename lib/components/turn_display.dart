import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:victory/providers/turn_provider.dart';
import 'package:victory/providers/points_provider.dart';
import 'package:victory/providers/player_names_provider.dart';
import 'package:victory/models/turn_state.dart';
import 'package:victory/constants/colors.dart';
import 'package:victory/constants/metrics.dart';
import 'package:victory/constants/fonts.dart';

class TurnDisplayComponent extends ConsumerWidget {
  const TurnDisplayComponent({super.key});

  String getWinnerMessage(WidgetRef ref) {
    final turnState = ref.watch(turnProvider);
    final pointsState = ref.watch(pointsProvider);
    final playerNamesState = ref.watch(playerNamesProvider);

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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final turnState = ref.watch(turnProvider);

    return Column(
      children: [
        if (turnState.number == AppMetrics.maxTurns)
          // Show winner message when it's turn 6
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 4.0,
              horizontal: AppMetrics.paddingSmall,
            ),
            child: Text(
              getWinnerMessage(ref),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: Colors.red,
                fontSize: AppFonts.victoryMessage,
                fontWeight: FontWeight.bold,
                letterSpacing: AppMetrics.letterSpacingLoose,
                shadows: [
                  Shadow(
                    color: AppColors.overlayMedium,
                    blurRadius: AppMetrics.blurRadiusLarge,
                    offset: const Offset(0, AppMetrics.offsetMedium),
                  ),
                ],
              ),
            ),
          )
        else ...[
          // Show normal turn info when not turn 6
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(
                    'TURN',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: AppFonts.turnText,
                      shadows: [
                        Shadow(
                          color: AppColors.grayOverlayMedium,
                          blurRadius: AppMetrics.blurRadiusXXLarge,
                          offset: const Offset(0, AppMetrics.offsetMedium),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppMetrics.spacingSmall),
                  Text(
                    '${turnState.number}',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: AppFonts.turnNumber,
                      fontWeight: FontWeight.w900,
                      shadows: [
                        Shadow(
                          color: AppColors.grayOverlayMedium,
                          blurRadius: AppMetrics.blurRadiusXXLarge,
                          offset: const Offset(0, AppMetrics.offsetMedium),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              LayoutBuilder(
                builder: (context, constraints) {
                  // Measure both texts to get the maximum width needed
                  final textStyle = Theme.of(context).textTheme.headlineSmall
                      ?.copyWith(
                        color: AppColors.secondary,
                        fontSize: AppFonts.phaseText,
                      );

                  final topTextPainter = TextPainter(
                    text: TextSpan(text: 'TOP PHASE', style: textStyle),
                    textDirection: TextDirection.ltr,
                  )..layout();

                  final bottomTextPainter = TextPainter(
                    text: TextSpan(text: 'BOTTOM PHASE', style: textStyle),
                    textDirection: TextDirection.ltr,
                  )..layout();

                  final maxWidth = [
                    topTextPainter.width,
                    bottomTextPainter.width,
                  ].reduce((a, b) => a > b ? a : b);

                  return SizedBox(
                    width: maxWidth,
                    child: Text(
                      '${turnState.phase == TurnPhase.top ? "TOP" : "BOTTOM"} PHASE',
                      style: textStyle?.copyWith(
                        shadows: [
                          Shadow(
                            color: AppColors.grayOverlayLight,
                            blurRadius: AppMetrics.blurRadiusLarge,
                            offset: const Offset(0, AppMetrics.offsetSmall),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ],
    );
  }
}
