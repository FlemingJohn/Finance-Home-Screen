import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'colors.dart';

/// Helper class to get theme-aware colors
class ThemeColors {
    /// App is dark-only. Helper kept for backward compatibility.
    static AppColorsProvider of(BuildContext context) {
        return AppColorsProvider();
    }
}

/// Provider for theme-aware colors
class AppColorsProvider {
    AppColorsProvider();

    Color get primaryBackground => AppColors.primaryBackground;

    Color get cardBackground => AppColors.cardBackground;

    Color get surfaceBackground => AppColors.surfaceBackground;

    Color get accentYellow => AppColors.accentYellow;

    Color get accentGreen => AppColors.accentGreen;

    Color get accentPurple => AppColors.accentPurple;

    Color get accentBlue => AppColors.accentBlue;

    Color get accentPink => AppColors.accentPink;

    Color get textPrimary => AppColors.textPrimary;

    Color get textSecondary => AppColors.textSecondary;

    Color get textTertiary => AppColors.textTertiary;

    Color get success => AppColors.success;

    Color get error => AppColors.error;

    Color get warning => AppColors.warning;

    Color get info => AppColors.info;

    Color get borderColor => AppColors.borderColor;

    Color get borderColorLight => AppColors.borderColorLight;

    List<Color> get chartColors => AppColors.chartColors;

    LinearGradient get cardGradient => AppColors.cardGradient;

    LinearGradient get accentGradient => AppColors.accentGradient;

    LinearGradient get purpleGradient => AppColors.purpleGradient;

    LinearGradient get offerGradient1 => AppColors.offerGradient1;

    LinearGradient get offerGradient2 => AppColors.offerGradient2;

    LinearGradient get offerGradient3 => AppColors.offerGradient3;

    LinearGradient get cardGradient1 => AppColors.cardGradient1;

    LinearGradient get cardGradient2 => AppColors.cardGradient2;

    LinearGradient get cardGradient3 => AppColors.cardGradient3;

    LinearGradient get cardGradient4 => AppColors.cardGradient4;
}
