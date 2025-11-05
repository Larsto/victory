import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:victory/components/turnPoints.dart';
import 'package:victory/providers/player_names_provider.dart';
import 'package:victory/providers/points_provider.dart';
import 'package:victory/constants/colors.dart';
import 'package:victory/constants/metrics.dart';

class PlayerComponent extends ConsumerStatefulWidget {
  final String leftHeaderText;
  final int primaryPoints;
  final String rightHeaderText;
  final int secondaryPoints;
  final bool isPlayerSelected;
  final bool topPlayer;
  final VoidCallback? onPlayerToggle;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;

  const PlayerComponent({
    super.key,
    required this.leftHeaderText,
    required this.primaryPoints,
    required this.rightHeaderText,
    required this.secondaryPoints,
    required this.topPlayer,
    this.isPlayerSelected = true,
    this.onPlayerToggle,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
  });

  @override
  ConsumerState<PlayerComponent> createState() => _PlayerComponentState();
}

class _PlayerComponentState extends ConsumerState<PlayerComponent> {
  late TextEditingController _playerNameController;

  @override
  void initState() {
    super.initState();
    _playerNameController = TextEditingController();
  }

  @override
  void dispose() {
    _playerNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final playerNames = ref.watch(playerNamesProvider);
    final pointsState = ref.watch(pointsProvider);

    // Update controller based on player number
    final currentPlayerName = widget.topPlayer
        ? playerNames.playerOneName
        : playerNames.playerTwoName;

    if (_playerNameController.text != currentPlayerName) {
      _playerNameController.text = currentPlayerName;
    }
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? AppColors.surface,
        borderRadius: BorderRadius.circular(AppMetrics.borderRadiusMedium),
        border: Border.all(
          color: widget.isPlayerSelected
              ? AppColors.borderActive
              : AppColors.borderInactive,
          width: widget.isPlayerSelected
              ? AppMetrics.borderWidthThick
              : AppMetrics.borderWidthThin,
        ),
        boxShadow: widget.isPlayerSelected
            ? [
                BoxShadow(
                  color: AppColors.overlayMedium,
                  blurRadius: AppMetrics.blurRadiusXXLarge,
                  spreadRadius: AppMetrics.spreadRadiusMedium,
                ),
              ]
            : [
                BoxShadow(
                  color: AppColors.shadowMedium,
                  blurRadius: AppMetrics.elevationMedium,
                  spreadRadius: AppMetrics.spreadRadiusSmall,
                ),
              ],
      ),
      padding: const EdgeInsets.all(AppMetrics.paddingSmall),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppMetrics.paddingMedium,
              vertical: AppMetrics.paddingSmall,
            ),
            decoration: BoxDecoration(
              color: widget.isPlayerSelected
                  ? AppColors.overlayLight
                  : AppColors.grayOverlayMedium,
              borderRadius: BorderRadius.circular(
                AppMetrics.borderRadiusXLarge,
              ),
              border: Border.all(
                color: widget.isPlayerSelected
                    ? AppColors.borderActive
                    : AppColors.borderInactive,
                width: AppMetrics.borderWidthMedium,
              ),
              boxShadow: [
                BoxShadow(
                  color: widget.isPlayerSelected
                      ? AppColors.overlayLight
                      : AppColors.shadowLight,
                  blurRadius: AppMetrics.blurRadiusXLarge,
                  spreadRadius: AppMetrics.spreadRadiusSmall,
                ),
              ],
            ),
            child: TextField(
              controller: _playerNameController,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: widget.isPlayerSelected
                    ? AppColors.textPrimary
                    : AppColors.textSecondary,
                fontWeight: FontWeight.bold,
                letterSpacing: AppMetrics.letterSpacingXLoose,
                shadows: widget.isPlayerSelected
                    ? [
                        Shadow(
                          color: AppColors.overlayMedium,
                          blurRadius: AppMetrics.blurRadiusLarge,
                          offset: const Offset(0, AppMetrics.offsetSmall),
                        ),
                      ]
                    : null,
              ),
              textAlign: TextAlign.center,
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                isDense: true,
              ),
              onChanged: (value) {
                if (widget.topPlayer) {
                  ref
                      .read(playerNamesProvider.notifier)
                      .updateLeftPlayerName(value);
                } else {
                  ref
                      .read(playerNamesProvider.notifier)
                      .updateRightPlayerName(value);
                }
              },
            ),
          ),
          const SizedBox(height: AppMetrics.spacingSmall),
          Row(
            children: [
              // Left Column
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.leftHeaderText,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.bold,
                        letterSpacing: AppMetrics.letterSpacingXXLoose,
                        shadows: [
                          Shadow(
                            color: AppColors.grayOverlayLight,
                            blurRadius: AppMetrics.blurRadiusSmall,
                            offset: const Offset(0, AppMetrics.offsetSmall),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    TurnPointsComponent(
                      turn1: 'T1',
                      points1: widget.topPlayer
                          ? pointsState.playerOnePrimaryT1
                          : pointsState.playerTwoPrimaryT1,
                      turn2: 'T2',
                      points2: widget.topPlayer
                          ? pointsState.playerOnePrimaryT2
                          : pointsState.playerTwoPrimaryT2,
                      turn3: 'T3',
                      points3: widget.topPlayer
                          ? pointsState.playerOnePrimaryT3
                          : pointsState.playerTwoPrimaryT3,
                      turn4: 'T4',
                      points4: widget.topPlayer
                          ? pointsState.playerOnePrimaryT4
                          : pointsState.playerTwoPrimaryT4,
                      turn5: 'T5',
                      points5: widget.topPlayer
                          ? pointsState.playerOnePrimaryT5
                          : pointsState.playerTwoPrimaryT5,
                      height: 60,
                    ),

                    const SizedBox(height: AppMetrics.spacingSmall),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: widget.isPlayerSelected
                              ? () {
                                  if (widget.topPlayer) {
                                    ref
                                        .read(pointsProvider.notifier)
                                        .decrementPlayerOnePrimary();
                                  } else {
                                    ref
                                        .read(pointsProvider.notifier)
                                        .decrementPlayerTwoPrimary();
                                  }
                                }
                              : null,
                          icon: Icon(
                            Icons.remove_circle_outline,
                            color: widget.isPlayerSelected
                                ? AppColors.iconActive
                                : AppColors.iconInactive,
                          ),
                          iconSize: AppMetrics.iconSizeMedium,
                          constraints: const BoxConstraints(
                            minWidth: 48,
                            minHeight: 48,
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: Text(
                            widget.primaryPoints.toString(),
                            style: Theme.of(context).textTheme.headlineLarge
                                ?.copyWith(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: AppMetrics.letterSpacingNormal,
                                  shadows: [
                                    Shadow(
                                      color: AppColors.shadowHeavy,
                                      blurRadius: AppMetrics.blurRadiusMedium,
                                      offset: const Offset(
                                        0,
                                        AppMetrics.offsetMedium,
                                      ),
                                    ),
                                  ],
                                ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        IconButton(
                          onPressed: widget.isPlayerSelected
                              ? () {
                                  if (widget.topPlayer) {
                                    ref
                                        .read(pointsProvider.notifier)
                                        .incrementPlayerOnePrimary();
                                  } else {
                                    ref
                                        .read(pointsProvider.notifier)
                                        .incrementPlayerTwoPrimary();
                                  }
                                }
                              : null,
                          icon: Icon(
                            Icons.add_circle_outline,
                            color: widget.isPlayerSelected
                                ? AppColors.iconActive
                                : AppColors.iconInactive,
                          ),
                          iconSize: AppMetrics.iconSizeMedium,
                          constraints: const BoxConstraints(
                            minWidth: 48,
                            minHeight: 48,
                          ),
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Divider
              Container(
                width: AppMetrics.dividerWidth,
                height: AppMetrics.dividerHeight,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.textMuted.withOpacity(0.8),
                      AppColors.textSecondary.withOpacity(0.6),
                      AppColors.textMuted.withOpacity(0.8),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.grayOverlayMedium,
                      blurRadius: AppMetrics.blurRadiusMedium,
                      spreadRadius: AppMetrics.spreadRadiusSmall,
                    ),
                  ],
                ),
              ),
              // Right Column
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.rightHeaderText,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.bold,
                        letterSpacing: AppMetrics.letterSpacingXXLoose,
                        shadows: [
                          Shadow(
                            color: AppColors.grayOverlayLight,
                            blurRadius: AppMetrics.blurRadiusSmall,
                            offset: const Offset(0, AppMetrics.offsetSmall),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    TurnPointsComponent(
                      turn1: 'T1',
                      points1: widget.topPlayer
                          ? pointsState.playerOneSecondaryT1
                          : pointsState.playerTwoSecondaryT1,
                      turn2: 'T2',
                      points2: widget.topPlayer
                          ? pointsState.playerOneSecondaryT2
                          : pointsState.playerTwoSecondaryT2,
                      turn3: 'T3',
                      points3: widget.topPlayer
                          ? pointsState.playerOneSecondaryT3
                          : pointsState.playerTwoSecondaryT3,
                      turn4: 'T4',
                      points4: widget.topPlayer
                          ? pointsState.playerOneSecondaryT4
                          : pointsState.playerTwoSecondaryT4,
                      turn5: 'T5',
                      points5: widget.topPlayer
                          ? pointsState.playerOneSecondaryT5
                          : pointsState.playerTwoSecondaryT5,
                      height: 60,
                    ),
                    const SizedBox(height: AppMetrics.spacingSmall),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: widget.isPlayerSelected
                              ? () {
                                  if (widget.topPlayer) {
                                    ref
                                        .read(pointsProvider.notifier)
                                        .decrementPlayerOneSecondary();
                                  } else {
                                    ref
                                        .read(pointsProvider.notifier)
                                        .decrementPlayerTwoSecondary();
                                  }
                                }
                              : null,
                          icon: Icon(
                            Icons.remove_circle_outline,
                            color: widget.isPlayerSelected
                                ? AppColors.iconActive
                                : AppColors.iconInactive,
                          ),
                          iconSize: AppMetrics.iconSizeMedium,
                          constraints: const BoxConstraints(
                            minWidth: 48,
                            minHeight: 48,
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: Text(
                            widget.secondaryPoints.toString(),
                            style: Theme.of(context).textTheme.headlineLarge
                                ?.copyWith(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: AppMetrics.letterSpacingNormal,
                                  shadows: [
                                    Shadow(
                                      color: AppColors.shadowHeavy,
                                      blurRadius: AppMetrics.blurRadiusMedium,
                                      offset: const Offset(
                                        0,
                                        AppMetrics.offsetMedium,
                                      ),
                                    ),
                                  ],
                                ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        IconButton(
                          onPressed: widget.isPlayerSelected
                              ? () {
                                  if (widget.topPlayer) {
                                    ref
                                        .read(pointsProvider.notifier)
                                        .incrementPlayerOneSecondary();
                                  } else {
                                    ref
                                        .read(pointsProvider.notifier)
                                        .incrementPlayerTwoSecondary();
                                  }
                                }
                              : null,
                          icon: Icon(
                            Icons.add_circle_outline,
                            color: widget.isPlayerSelected
                                ? AppColors.iconActive
                                : AppColors.iconInactive,
                          ),
                          iconSize: AppMetrics.iconSizeMedium,
                          constraints: const BoxConstraints(
                            minWidth: 48,
                            minHeight: 48,
                          ),
                          padding: EdgeInsets.zero,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: AppMetrics.spacingSmall),
              InkWell(
                onTap: () {
                  final currentValue = widget.topPlayer
                      ? pointsState.playerOneBattleReady
                      : pointsState.playerTwoBattleReady;
                  if (widget.topPlayer) {
                    ref
                        .read(pointsProvider.notifier)
                        .setPlayerOneBattleReady(!currentValue);
                  } else {
                    ref
                        .read(pointsProvider.notifier)
                        .setPlayerTwoBattleReady(!currentValue);
                  }
                },
                borderRadius: BorderRadius.circular(
                  AppMetrics.borderRadiusSmall,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4.0,
                    vertical: 4.0,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: widget.topPlayer
                            ? pointsState.playerOneBattleReady
                            : pointsState.playerTwoBattleReady,
                        onChanged: (bool? value) {
                          if (value != null) {
                            if (widget.topPlayer) {
                              ref
                                  .read(pointsProvider.notifier)
                                  .setPlayerOneBattleReady(value);
                            } else {
                              ref
                                  .read(pointsProvider.notifier)
                                  .setPlayerTwoBattleReady(value);
                            }
                          }
                        },
                        activeColor: AppColors.primary,
                        checkColor: AppColors.white,
                        side: BorderSide(
                          color: widget.isPlayerSelected
                              ? AppColors.borderActive
                              : AppColors.borderInactive,
                          width: 2,
                        ),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      const SizedBox(width: 4.0),
                      Text(
                        'GRAND STRATEGY DONE',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.bold,
                              letterSpacing: AppMetrics.letterSpacingLoose,
                              fontSize: 12,
                            ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
