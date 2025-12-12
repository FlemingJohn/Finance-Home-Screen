import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';
import '../../providers/theme_provider.dart';

/// Modern search bar widget for dashboard
class DashboardSearchBar extends StatelessWidget {
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final String hintText;

  const DashboardSearchBar({
    super.key,
    this.onTap,
    this.onChanged,
    this.controller,
    this.hintText = 'Search transactions, cards, bills...',
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeProvider>().isDarkMode;
    final textPrimary = isDark
        ? AppColors.textPrimary
        : AppColorsLight.textPrimary;
    final textSecondary = isDark
        ? AppColors.textSecondary
        : AppColorsLight.textSecondary;
    final cardBg = isDark
        ? AppColors.cardBackground
        : AppColorsLight.cardBackground;
    final borderColor = isDark
        ? AppColors.borderColor
        : AppColorsLight.borderColor;
    final accentGreen = isDark
        ? AppColors.accentGreen
        : AppColorsLight.accentGreen;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppConstants.spaceL,
        vertical: AppConstants.spaceM,
      ),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withOpacity(0.2)
                : Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        onTap: onTap,
        style: AppTypography.bodyMedium.copyWith(color: textPrimary),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppTypography.bodyMedium.copyWith(
            color: textSecondary.withOpacity(0.6),
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: textSecondary,
            size: 24,
          ),
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Filter button
              Container(
                margin: const EdgeInsets.only(right: 4),
                decoration: BoxDecoration(
                  color: accentGreen.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: IconButton(
                  icon: Icon(Icons.tune_rounded, color: accentGreen, size: 20),
                  onPressed: () {
                    // TODO: Open filter options
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Filter options coming soon!'),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: cardBg,
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  tooltip: 'Filters',
                ),
              ),
            ],
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spaceM,
            vertical: AppConstants.spaceM,
          ),
        ),
      ),
    );
  }
}
