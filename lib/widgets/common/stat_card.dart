import 'package:flutter/material.dart';
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';

/// Statistic card widget
class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String? changePercentage;
  final bool isPositive;
  final IconData? icon;
  final Color? accentColor;
  final VoidCallback? onTap;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    this.changePercentage,
    this.isPositive = true,
    this.icon,
    this.accentColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color =
        accentColor ?? (isPositive ? AppColors.accentGreen : AppColors.error);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppConstants.spaceM),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppConstants.radiusM),
          border: Border.all(color: AppColors.borderColor, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: AppTypography.bodySmall),
                if (icon != null)
                  Icon(icon, size: AppConstants.iconS, color: color),
              ],
            ),
            const SizedBox(height: AppConstants.spaceS),
            Text(
              value,
              style: AppTypography.h2.copyWith(fontWeight: FontWeight.bold),
            ),
            if (changePercentage != null) ...[
              const SizedBox(height: AppConstants.spaceXS),
              Row(
                children: [
                  Icon(
                    isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                    size: AppConstants.iconXS,
                    color: color,
                  ),
                  const SizedBox(width: AppConstants.spaceXS),
                  Text(
                    changePercentage!,
                    style: AppTypography.caption.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
