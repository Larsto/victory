import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:victory/providers/player_names_provider.dart';

class PointsComponent extends ConsumerStatefulWidget {
  final String leftBottomText;
  final String rightBottomText;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;

  const PointsComponent({
    super.key,
    required this.leftBottomText,
    required this.rightBottomText,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
  });

  @override
  ConsumerState<PointsComponent> createState() => _PointsComponentState();
}

class _PointsComponentState extends ConsumerState<PointsComponent> {
  late TextEditingController leftTopController;
  late TextEditingController rightTopController;

  @override
  void initState() {
    super.initState();
    leftTopController = TextEditingController();
    rightTopController = TextEditingController();
  }

  @override
  void dispose() {
    leftTopController.dispose();
    rightTopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final playerNames = ref.watch(playerNamesProvider);

    // Update controllers when provider state changes
    if (leftTopController.text != playerNames.leftPlayerName) {
      leftTopController.text = playerNames.leftPlayerName;
    }
    if (rightTopController.text != playerNames.rightPlayerName) {
      rightTopController.text = playerNames.rightPlayerName;
    }
    return Container(
      decoration: BoxDecoration(
        color:
            widget.backgroundColor ??
            Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: leftTopController,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color:
                        widget.textColor ??
                        Theme.of(context).colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                  onChanged: (value) {
                    ref
                        .read(playerNamesProvider.notifier)
                        .updateLeftPlayerName(value);
                  },
                ),
                Text(
                  widget.leftBottomText,
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color:
                        widget.textColor ??
                        Theme.of(
                          context,
                        ).colorScheme.onPrimaryContainer.withOpacity(0.9),
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // Divider
          Container(
            width: 1,
            height: 40,
            color: Theme.of(context).colorScheme.outline.withOpacity(0.5),
            margin: const EdgeInsets.symmetric(horizontal: 16),
          ),

          // Right Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  controller: rightTopController,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color:
                        widget.textColor ??
                        Theme.of(context).colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                  onChanged: (value) {
                    ref
                        .read(playerNamesProvider.notifier)
                        .updateRightPlayerName(value);
                  },
                ),
                Text(
                  widget.rightBottomText,
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color:
                        widget.textColor ??
                        Theme.of(
                          context,
                        ).colorScheme.onPrimaryContainer.withOpacity(0.9),
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
