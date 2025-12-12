import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'colors.dart';
import '../../providers/theme_provider.dart';

/// Helper class to get theme-aware colors
class ThemeColors {
  /// Get current theme colors based on theme mode
  static AppColorsProvider of(BuildContext context) {
    final isDark = context.watch<ThemeProvider>().isDarkMode;
    return AppColorsProvider(isDark);
  }
}

/// Provider for theme-aware colors
class AppColorsProvider {
  final bool isDarkMode;

  AppColorsProvider(this.isDarkMode);

  Color get primaryBackground => isDarkMode
      ? AppColors.primaryBackground
      : AppColorsLight.primaryBackground;

  Color get cardBackground =>
      isDarkMode ? AppColors.cardBackground : AppColorsLight.cardBackground;

  Color get surfaceBackground => isDarkMode
      ? AppColors.surfaceBackground
      : AppColorsLight.surfaceBackground;

  Color get accentYellow =>
      isDarkMode ? AppColors.accentYellow : AppColorsLight.accentYellow;

  Color get accentGreen =>
      isDarkMode ? AppColors.accentGreen : AppColorsLight.accentGreen;

  Color get accentPurple =>
      isDarkMode ? AppColors.accentPurple : AppColorsLight.accentPurple;

  Color get accentBlue =>
      isDarkMode ? AppColors.accentBlue : AppColorsLight.accentBlue;

  Color get accentPink =>
      isDarkMode ? AppColors.accentPink : AppColorsLight.accentPink;

  Color get textPrimary =>
      isDarkMode ? AppColors.textPrimary : AppColorsLight.textPrimary;

  Color get textSecondary =>
      isDarkMode ? AppColors.textSecondary : AppColorsLight.textSecondary;

  Color get textTertiary =>
      isDarkMode ? AppColors.textTertiary : AppColorsLight.textTertiary;

  Color get success => isDarkMode ? AppColors.success : AppColorsLight.success;

  Color get error => isDarkMode ? AppColors.error : AppColorsLight.error;

  Color get warning => isDarkMode ? AppColors.warning : AppColorsLight.warning;

  Color get info => isDarkMode ? AppColors.info : AppColorsLight.info;

  Color get borderColor =>
      isDarkMode ? AppColors.borderColor : AppColorsLight.borderColor;

  Color get borderColorLight =>
      isDarkMode ? AppColors.borderColorLight : AppColorsLight.borderColorLight;

  List<Color> get chartColors =>
      isDarkMode ? AppColors.chartColors : AppColorsLight.chartColors;

  LinearGradient get cardGradient =>
      isDarkMode ? AppColors.cardGradient : AppColorsLight.cardGradient;

  LinearGradient get accentGradient =>
      isDarkMode ? AppColors.accentGradient : AppColorsLight.accentGradient;

  LinearGradient get purpleGradient =>
      isDarkMode ? AppColors.purpleGradient : AppColorsLight.purpleGradient;

  LinearGradient get offerGradient1 =>
      isDarkMode ? AppColors.offerGradient1 : AppColorsLight.offerGradient1;

  LinearGradient get offerGradient2 =>
      isDarkMode ? AppColors.offerGradient2 : AppColorsLight.offerGradient2;

  LinearGradient get offerGradient3 =>
      isDarkMode ? AppColors.offerGradient3 : AppColorsLight.offerGradient3;

  LinearGradient get cardGradient1 =>
      isDarkMode ? AppColors.cardGradient1 : AppColorsLight.cardGradient1;

  LinearGradient get cardGradient2 =>
      isDarkMode ? AppColors.cardGradient2 : AppColorsLight.cardGradient2;

  LinearGradient get cardGradient3 =>
      isDarkMode ? AppColors.cardGradient3 : AppColorsLight.cardGradient3;

  LinearGradient get cardGradient4 =>
      isDarkMode ? AppColors.cardGradient4 : AppColorsLight.cardGradient4;
}
