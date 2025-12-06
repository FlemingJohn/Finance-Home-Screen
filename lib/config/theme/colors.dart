import 'package:flutter/material.dart';

/// App color palette for the finance dashboard
class AppColors {
  // Background Colors
  static const Color primaryBackground = Color(0xFF1A1A1A);
  static const Color cardBackground = Color(0xFF2D2D2D);
  static const Color surfaceBackground = Color(0xFF242424);

  // Accent Colors
  static const Color accentYellow = Color(0xFFF4E04D);
  static const Color accentGreen = Color(0xFFB8FF57);
  static const Color accentPurple = Color(0xFF8B7FFF);
  static const Color accentBlue = Color(0xFF6B9EFF);
  static const Color accentPink = Color(0xFFFF6B9E);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA0A0A0);
  static const Color textTertiary = Color(0xFF6B6B6B);

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFFF5252);
  static const Color warning = Color(0xFFFFA726);
  static const Color info = Color(0xFF42A5F5);

  // Chart Colors
  static const List<Color> chartColors = [
    accentGreen,
    accentYellow,
    accentPurple,
    accentBlue,
    accentPink,
  ];

  // Gradient Colors
  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2D2D2D), Color(0xFF1F1F1F)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [accentYellow, accentGreen],
  );

  static const LinearGradient purpleGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF8B7FFF), Color(0xFF6B5FDF)],
  );

  // Border Colors
  static const Color borderColor = Color(0xFF3D3D3D);
  static const Color borderColorLight = Color(0xFF4D4D4D);
}
