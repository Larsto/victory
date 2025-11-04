import 'package:flutter/material.dart';

/// Centralized color definitions for the Victory Points app
class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFFDC143C); // Crimson red
  static const Color secondary = Color(0xFFB0B0B0); // Light gray

  // Background Colors
  static const Color backgroundDark = Color(0xFF1A1A1A); // Very dark gray
  static const Color surface = Color(0xFF2A2A2A); // Dark gray
  static const Color surfaceLight = Color(0xFF404040); // Medium dark gray

  // Text Colors
  static const Color textPrimary = Color(0xFFE0E0E0); // Light gray text
  static const Color textSecondary = Color(0xFFB0B0B0); // Medium gray text
  static const Color textMuted = Color(0xFF808080); // Muted gray text
  static const Color textDisabled = Color(0xFF606060); // Disabled gray text

  // Border Colors
  static const Color borderActive = primary; // Red border for active elements
  static const Color borderInactive =
      surfaceLight; // Gray border for inactive elements

  // Icon Colors
  static const Color iconActive = primary; // Red icons when active
  static const Color iconInactive = textDisabled; // Gray icons when inactive

  // Utility Colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;

  // Shadow and Overlay Colors
  static Color shadowLight = black.withOpacity(0.3);
  static Color shadowMedium = black.withOpacity(0.5);
  static Color shadowHeavy = black.withOpacity(0.7);

  static Color overlayLight = primary.withOpacity(0.2);
  static Color overlayMedium = primary.withOpacity(0.3);
  static Color overlayHeavy = primary.withOpacity(0.5);

  static Color grayOverlayLight = textMuted.withOpacity(0.2);
  static Color grayOverlayMedium = textMuted.withOpacity(0.3);
  static Color grayOverlayHeavy = textMuted.withOpacity(0.5);
}
