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

  static const LinearGradient offerGradient1 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6B9EFF), Color(0xFF8B7FFF)],
  );

  static const LinearGradient offerGradient2 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF6B9E), Color(0xFFFF9A56)],
  );

  static const LinearGradient offerGradient3 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFB8FF57), Color(0xFF00D9A5)],
  );

  static const LinearGradient cardGradient1 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6B5FDF), Color(0xFF4B3FBF)],
  );

  static const LinearGradient cardGradient2 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF6B9E), Color(0xFFD94B7E)],
  );

  static const LinearGradient cardGradient3 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF00D9A5), Color(0xFF00B985)],
  );

  static const LinearGradient cardGradient4 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFA726), Color(0xFFFF8706)],
  );

  // Border Colors
  static const Color borderColor = Color(0xFF3D3D3D);
  static const Color borderColorLight = Color(0xFF4D4D4D);
}

/// Light theme color palette
class AppColorsLight {
  // Background Colors
  static const Color primaryBackground = Color(0xFFF5F5F5);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color surfaceBackground = Color(0xFFFAFAFA);

  // Accent Colors (slightly adjusted for light mode)
  static const Color accentYellow = Color(0xFFF4C430);
  static const Color accentGreen = Color(0xFF7CB342);
  static const Color accentPurple = Color(0xFF7E57C2);
  static const Color accentBlue = Color(0xFF5C6BC0);
  static const Color accentPink = Color(0xFFEC407A);

  // Text Colors
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textTertiary = Color(0xFF999999);

  // Status Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFE53935);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);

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
    colors: [Color(0xFFFFFFFF), Color(0xFFF5F5F5)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF4C430), Color(0xFF7CB342)],
  );

  static const LinearGradient purpleGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF7E57C2), Color(0xFF5E35B1)],
  );

  static const LinearGradient offerGradient1 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF5C6BC0), Color(0xFF7E57C2)],
  );

  static const LinearGradient offerGradient2 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFEC407A), Color(0xFFFF7043)],
  );

  static const LinearGradient offerGradient3 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF7CB342), Color(0xFF26A69A)],
  );

  static const LinearGradient cardGradient1 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF5E35B1), Color(0xFF4527A0)],
  );

  static const LinearGradient cardGradient2 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFEC407A), Color(0xFFD81B60)],
  );

  static const LinearGradient cardGradient3 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF26A69A), Color(0xFF00897B)],
  );

  static const LinearGradient cardGradient4 = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF9800), Color(0xFFF57C00)],
  );

  // Border Colors
  static const Color borderColor = Color(0xFFE0E0E0);
  static const Color borderColorLight = Color(0xFFEEEEEE);
}
