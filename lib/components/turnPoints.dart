import 'package:flutter/material.dart';
import 'package:victory/constants/colors.dart';
import 'package:victory/constants/metrics.dart';

class TurnPointsComponent extends StatelessWidget {
  final String turn1;
  final int points1;
  final String turn2;
  final int points2;
  final String turn3;
  final int points3;
  final String turn4;
  final int points4;
  final String turn5;
  final int points5;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;

  const TurnPointsComponent({
    super.key,
    required this.turn1,
    required this.points1,
    required this.turn2,
    required this.points2,
    required this.turn3,
    required this.points3,
    required this.turn4,
    required this.points4,
    required this.turn5,
    required this.points5,
    this.width,
    this.height,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding ?? const EdgeInsets.all(AppMetrics.paddingSmall),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppMetrics.borderRadiusSmall),
        boxShadow: const [],
      ),
      child: Row(
        children: [
          // Column 1
          Expanded(child: _buildColumn(context, turn1, points1)),
          _buildDivider(),

          // Column 2
          Expanded(child: _buildColumn(context, turn2, points2)),
          _buildDivider(),

          // Column 3
          Expanded(child: _buildColumn(context, turn3, points3)),
          _buildDivider(),

          // Column 4
          Expanded(child: _buildColumn(context, turn4, points4)),
          _buildDivider(),

          // Column 5
          Expanded(child: _buildColumn(context, turn5, points5)),
        ],
      ),
    );
  }

  Widget _buildColumn(BuildContext context, String text, int value) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: TextStyle(fontSize: 12, color: AppColors.textPrimary),
          maxLines: 2,
        ),
        SizedBox(height: AppMetrics.spacingXSmall),
        Text(
          value.toString(),
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            letterSpacing: AppMetrics.letterSpacingNormal,
            fontSize: 12,
            shadows: const [],
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      width: AppMetrics.borderWidthThin,
      height: 30.0,
      margin: const EdgeInsets.symmetric(horizontal: AppMetrics.spacingXSmall),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.textMuted.withOpacity(0.3),
            AppColors.textSecondary.withOpacity(0.6),
            AppColors.textMuted.withOpacity(0.3),
          ],
        ),
      ),
    );
  }
}
