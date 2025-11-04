import 'package:flutter/material.dart';

class TurnComponent extends StatelessWidget {
  final String title;
  final int number;
  final IconData? leftIcon;
  final IconData? rightIcon;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;

  const TurnComponent({
    super.key,
    required this.title,
    required this.number,
    this.leftIcon,
    this.rightIcon,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color:
            backgroundColor ?? Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color:
                  textColor ?? Theme.of(context).colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              if (leftIcon != null)
                Icon(
                  leftIcon!,
                  color:
                      textColor ??
                      Theme.of(context).colorScheme.onPrimaryContainer,
                  size: 24,
                )
              else
                const SizedBox(width: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  number.toString(),
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color:
                        textColor ??
                        Theme.of(context).colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              if (rightIcon != null)
                Icon(
                  rightIcon!,
                  color:
                      textColor ??
                      Theme.of(context).colorScheme.onPrimaryContainer,
                  size: 24,
                )
              else
                const SizedBox(width: 24),
            ],
          ),
        ],
      ),
    );
  }
}
