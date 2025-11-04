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
        color:
            widget.backgroundColor ??
            Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: widget.isPlayerSelected
              ? Colors.blue
              : Theme.of(context).colorScheme.outline.withOpacity(0.2),
          width: widget.isPlayerSelected ? 2 : 1,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: widget.isPlayerSelected
                  ? Colors.blue.withOpacity(0.2)
                  : Colors.grey.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: widget.isPlayerSelected ? Colors.blue : Colors.grey,
                width: 2,
              ),
            ),
            child: TextField(
              controller: _playerNameController,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: widget.isPlayerSelected
                    ? Colors.blue[700]
                    : Colors.grey[700],
                fontWeight: FontWeight.bold,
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
                        color:
                            widget.textColor ??
                            Theme.of(context).colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.w500,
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
                          icon: const Icon(Icons.remove_circle_outline),
                          iconSize: 20,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            widget.primaryPoints.toString(),
                            style: Theme.of(context).textTheme.headlineLarge
                                ?.copyWith(
                                  color:
                                      widget.textColor ??
                                      Theme.of(
                                        context,
                                      ).colorScheme.onPrimaryContainer,
                                  fontWeight: FontWeight.bold,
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
                          icon: const Icon(Icons.add_circle_outline),
                          iconSize: 20,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Divider
              Container(
                width: 1,
                height: 60,
                color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
              ),
              // Right Column
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.rightHeaderText,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color:
                            widget.textColor ??
                            Theme.of(context).colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.w500,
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
                          icon: const Icon(Icons.remove_circle_outline),
                          iconSize: 20,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            widget.secondaryPoints.toString(),
                            style: Theme.of(context).textTheme.headlineLarge
                                ?.copyWith(
                                  color:
                                      widget.textColor ??
                                      Theme.of(
                                        context,
                                      ).colorScheme.onPrimaryContainer,
                                  fontWeight: FontWeight.bold,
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
                          icon: const Icon(Icons.add_circle_outline),
                          iconSize: 20,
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
