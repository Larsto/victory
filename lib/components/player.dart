import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:victory/providers/player_names_provider.dart';
import 'package:victory/providers/points_provider.dart';
import 'package:victory/models/turn_state.dart';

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

    // Update controller based on player number
    final currentPlayerName = widget.topPlayer
        ? playerNames.leftPlayerName
        : playerNames.rightPlayerName;

    if (_playerNameController.text != currentPlayerName) {
      _playerNameController.text = currentPlayerName;
    }
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: widget.isPlayerSelected
              ? const Color(0xFFDC143C)
              : const Color(0xFF404040),
          width: widget.isPlayerSelected ? 3 : 1,
        ),
        boxShadow: widget.isPlayerSelected
            ? [
                BoxShadow(
                  color: const Color(0xFFDC143C).withOpacity(0.3),
                  blurRadius: 12,
                  spreadRadius: 2,
                ),
              ]
            : [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 6,
                  spreadRadius: 1,
                ),
              ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: widget.isPlayerSelected
                  ? const Color(0xFFDC143C).withOpacity(0.2)
                  : const Color(0xFF404040).withOpacity(0.3),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: widget.isPlayerSelected
                    ? const Color(0xFFDC143C)
                    : const Color(0xFF404040),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: widget.isPlayerSelected
                      ? const Color(0xFFDC143C).withOpacity(0.2)
                      : Colors.black.withOpacity(0.3),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: TextField(
              controller: _playerNameController,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: widget.isPlayerSelected
                    ? const Color(0xFFFFD700)
                    : const Color(0xFFB0B0B0),
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                shadows: widget.isPlayerSelected
                    ? [
                        Shadow(
                          color: const Color(0xFFFFD700).withOpacity(0.5),
                          blurRadius: 5.0,
                          offset: const Offset(0, 1),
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
          const SizedBox(height: 8),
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
                        color: const Color(0xFFFFD700),
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        shadows: [
                          Shadow(
                            color: const Color(0xFFFFD700).withOpacity(0.3),
                            blurRadius: 3.0,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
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
                                ? const Color(0xFFDC143C)
                                : const Color(0xFF606060),
                          ),
                          iconSize: 24,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            widget.primaryPoints.toString(),
                            style: Theme.of(context).textTheme.headlineLarge
                                ?.copyWith(
                                  color: const Color(0xFFE0E0E0),
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.0,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withOpacity(0.7),
                                      blurRadius: 4.0,
                                      offset: const Offset(0, 2),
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
                                ? const Color(0xFFDC143C)
                                : const Color(0xFF606060),
                          ),
                          iconSize: 24,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Divider
              Container(
                width: 2,
                height: 70,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFFDC143C).withOpacity(0.8),
                      const Color(0xFFFFD700).withOpacity(0.6),
                      const Color(0xFFDC143C).withOpacity(0.8),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFDC143C).withOpacity(0.3),
                      blurRadius: 4.0,
                      spreadRadius: 1.0,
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
                        color: const Color(0xFFFFD700),
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        shadows: [
                          Shadow(
                            color: const Color(0xFFFFD700).withOpacity(0.3),
                            blurRadius: 3.0,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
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
                                ? const Color(0xFFDC143C)
                                : const Color(0xFF606060),
                          ),
                          iconSize: 24,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            widget.secondaryPoints.toString(),
                            style: Theme.of(context).textTheme.headlineLarge
                                ?.copyWith(
                                  color: const Color(0xFFE0E0E0),
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.0,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withOpacity(0.7),
                                      blurRadius: 4.0,
                                      offset: const Offset(0, 2),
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
                                ? const Color(0xFFDC143C)
                                : const Color(0xFF606060),
                          ),
                          iconSize: 24,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
