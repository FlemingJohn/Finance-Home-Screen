import 'package:flutter/material.dart' as material;
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'colors.dart';
import 'typography.dart';
import '../constants.dart';

/// App theme configuration using shadcn_flutter
class AppTheme {
  static material.ThemeData get darkTheme {
    final colorScheme = material.ColorScheme.dark(
      primary: AppColors.accentGreen,
      secondary: AppColors.accentYellow,
      surface: AppColors.cardBackground,
      error: AppColors.error,
      onPrimary: AppColors.primaryBackground,
      onSecondary: AppColors.primaryBackground,
      onSurface: AppColors.textPrimary,
      onError: material.Colors.white,
    );

    return material.ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.primaryBackground,
      fontFamily: AppTypography.fontFamily,

      // Card Theme
      cardTheme: material.CardThemeData(
        color: AppColors.cardBackground,
        elevation: AppConstants.cardElevation,
        shape: material.RoundedRectangleBorder(
          borderRadius: material.BorderRadius.circular(AppConstants.radiusM),
          side: material.BorderSide(
            color: AppColors.borderColor,
            width: AppConstants.cardBorderWidth,
          ),
        ),
      ),

      // AppBar Theme
      appBarTheme: material.AppBarTheme(
        backgroundColor: material.Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTypography.h2,
        iconTheme: material.IconThemeData(
          color: AppColors.textPrimary,
          size: AppConstants.iconM,
        ),
      ),

      // Text Theme
      textTheme: material.TextTheme(
        displayLarge: AppTypography.display1,
        displayMedium: AppTypography.display2,
        displaySmall: AppTypography.display3,
        headlineLarge: AppTypography.h1,
        headlineMedium: AppTypography.h2,
        headlineSmall: AppTypography.h3,
        titleLarge: AppTypography.h4,
        bodyLarge: AppTypography.bodyLarge,
        bodyMedium: AppTypography.bodyMedium,
        bodySmall: AppTypography.bodySmall,
        labelLarge: AppTypography.button,
        labelMedium: AppTypography.caption,
        labelSmall: AppTypography.label,
      ),

      // Icon Theme
      iconTheme: material.IconThemeData(
        color: AppColors.textPrimary,
        size: AppConstants.iconM,
      ),

      // Divider Theme
      dividerTheme: material.DividerThemeData(
        color: AppColors.borderColor,
        thickness: 1,
        space: AppConstants.spaceM,
      ),
    );
  }

  /// shadcn_flutter theme data
  static ThemeData get shadTheme {
    return ThemeData(
      colorScheme: ColorScheme(
        brightness: Brightness.dark,
        primary: AppColors.accentGreen,
        primaryForeground: AppColors.primaryBackground,
        secondary: AppColors.accentYellow,
        secondaryForeground: AppColors.primaryBackground,
        destructive: AppColors.error,
        destructiveForeground: material.Colors.white,
        muted: AppColors.surfaceBackground,
        mutedForeground: AppColors.textSecondary,
        accent: AppColors.accentPurple,
        accentForeground: material.Colors.white,
        popover: AppColors.cardBackground,
        popoverForeground: AppColors.textPrimary,
        card: AppColors.cardBackground,
        cardForeground: AppColors.textPrimary,
        border: AppColors.borderColor,
        input: AppColors.borderColorLight,
        ring: AppColors.accentGreen,
        background: AppColors.primaryBackground,
        foreground: AppColors.textPrimary,
        // Chart colors
        chart1: AppColors.accentGreen,
        chart2: AppColors.accentYellow,
        chart3: AppColors.accentPurple,
        chart4: AppColors.accentBlue,
        chart5: AppColors.accentPink,
        // Sidebar colors
        sidebar: AppColors.cardBackground,
        sidebarForeground: AppColors.textPrimary,
        sidebarPrimary: AppColors.accentGreen,
        sidebarPrimaryForeground: AppColors.primaryBackground,
        sidebarAccent: AppColors.accentPurple,
        sidebarAccentForeground: material.Colors.white,
        sidebarBorder: AppColors.borderColor,
        sidebarRing: AppColors.accentGreen,
      ),
      radius: AppConstants.radiusM,
    );
  }

  // Light theme has been removed; app is dark-only.

  /// Get shadcn theme based on dark mode
  static ThemeData getShadTheme(bool isDarkMode) {
    // Always return the dark `shadTheme` to enforce a single theme.
    return shadTheme;
  }
}
