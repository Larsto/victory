import 'package:flutter/material.dart';

class PlayerComponent extends StatelessWidget {
  final String leftHeaderText;
  final int leftPoints;
  final String rightHeaderText;
  final int rightPoints;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;

  const PlayerComponent({
    super.key,
    required this.leftHeaderText,
    required this.leftPoints,
    required this.rightHeaderText,
    required this.rightPoints,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color:
            backgroundColor ?? Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text('data'),
          Row(
            children: [
              // Left Column
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      leftHeaderText,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color:
                            textColor ??
                            Theme.of(context).colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      leftPoints.toString(),
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color:
                            textColor ??
                            Theme.of(context).colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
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
                      rightHeaderText,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color:
                            textColor ??
                            Theme.of(context).colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      rightPoints.toString(),
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color:
                            textColor ??
                            Theme.of(context).colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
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
