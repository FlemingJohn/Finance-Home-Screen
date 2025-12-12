import 'package:flutter/material.dart';
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';
import '../../services/format_service.dart';

/// Spending category model
class SpendingCategory {
  final String name;
  final IconData icon;
  final double amount;
  final double percentage;
  final Color color;

  SpendingCategory({
    required this.name,
    required this.icon,
    required this.amount,
    required this.percentage,
    required this.color,
  });
}

/// Spending insights card showing category breakdown
class SpendingInsightsCard extends StatelessWidget {
  final List<SpendingCategory> categories;
  final double totalSpending;

  const SpendingInsightsCard({
    super.key,
    required this.categories,
    required this.totalSpending,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppConstants.spaceM),
      padding: const EdgeInsets.all(AppConstants.spaceL),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppConstants.radiusL),
        border: Border.all(color: AppColors.borderColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Spending Insights', style: AppTypography.h3),
              Text(
                'This Month',
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spaceS),
          Text(
            FormatService.formatCurrency(totalSpending),
            style: AppTypography.h2,
          ),
          const SizedBox(height: AppConstants.spaceL),
          // Progress bar showing all categories
          _buildCombinedProgressBar(),
          const SizedBox(height: AppConstants.spaceL),
          // Category list
          ...categories.map((category) => _buildCategoryItem(category)),
        ],
      ),
    );
  }

  Widget _buildCombinedProgressBar() {
    return Container(
      height: 8,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.radiusS),
        color: AppColors.surfaceBackground,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppConstants.radiusS),
        child: Row(
          children: categories.map((category) {
            return Expanded(
              flex: (category.percentage * 100).toInt(),
              child: Container(color: category.color),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildCategoryItem(SpendingCategory category) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppConstants.spaceM),
      child: Row(
        children: [
          // Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: category.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppConstants.radiusS),
            ),
            child: Icon(
              category.icon,
              color: category.color,
              size: AppConstants.iconS,
            ),
          ),
          const SizedBox(width: AppConstants.spaceM),
          // Category name and amount
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(category.name, style: AppTypography.bodyMedium),
                const SizedBox(height: 2),
                Text(
                  FormatService.formatCurrency(category.amount),
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          // Percentage
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spaceS,
              vertical: AppConstants.spaceXS,
            ),
            decoration: BoxDecoration(
              color: category.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppConstants.radiusS),
            ),
            child: Text(
              '${(category.percentage * 100).toStringAsFixed(0)}%',
              style: AppTypography.captionBold.copyWith(color: category.color),
            ),
          ),
        ],
      ),
    );
  }
}
