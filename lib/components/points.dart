import 'package:flutter/material.dart';

class PointsComponent extends StatefulWidget {
  final String leftTopText;
  final String leftBottomText;
  final String rightTopText;
  final String rightBottomText;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final Function(String)? onLeftTopTextChanged;
  final Function(String)? onRightTopTextChanged;

  const PointsComponent({
    super.key,
    required this.leftTopText,
    required this.leftBottomText,
    required this.rightTopText,
    required this.rightBottomText,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
    this.onLeftTopTextChanged,
    this.onRightTopTextChanged,
  });

  @override
  State<PointsComponent> createState() => _PointsComponentState();
}

class _PointsComponentState extends State<PointsComponent> {
  late TextEditingController leftTopController;
  late TextEditingController rightTopController;

  @override
  void initState() {
    super.initState();
    leftTopController = TextEditingController(text: widget.leftTopText);
    rightTopController = TextEditingController(text: widget.rightTopText);
  }

  @override
  void dispose() {
    leftTopController.dispose();
    rightTopController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                  onChanged: widget.onLeftTopTextChanged,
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
                  onChanged: widget.onRightTopTextChanged,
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
