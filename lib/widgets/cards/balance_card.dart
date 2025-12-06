import 'package:flutter/material.dart';
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';
import '../../services/format_service.dart';
import '../charts/line_chart_widget.dart';
import '../../models/chart_data.dart';

/// Balance card widget showing total balance and trend
class BalanceCard extends StatelessWidget {
  final double balance;
  final double growthPercentage;
  final List<LineChartDataPoint> trendData;
  final VoidCallback? onTap;

  const BalanceCard({
    super.key,
    required this.balance,
    required this.growthPercentage,
    required this.trendData,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isPositive = growthPercentage >= 0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(AppConstants.spaceM),
        padding: const EdgeInsets.all(AppConstants.spaceL),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(AppConstants.radiusL),
          border: Border.all(color: AppColors.borderColor, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Balance',
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spaceS,
                    vertical: AppConstants.spaceXS,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.accentYellow,
                    borderRadius: BorderRadius.circular(AppConstants.radiusS),
                  ),
                  child: Text(
                    '${isPositive ? '+' : ''}${growthPercentage.toStringAsFixed(1)}%',
                    style: AppTypography.captionBold.copyWith(
                      color: AppColors.primaryBackground,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppConstants.spaceS),
            Text(
              FormatService.formatCurrency(balance),
              style: AppTypography.display2,
            ),
            const SizedBox(height: AppConstants.spaceM),
            LineChartWidget(
              data: trendData,
              height: 80,
              lineColor: AppColors.accentGreen,
              gradientStartColor: AppColors.accentGreen,
            ),
            const SizedBox(height: AppConstants.spaceM),
            Row(
              children: [
                Icon(
                  isPositive ? Icons.trending_up : Icons.trending_down,
                  size: AppConstants.iconS,
                  color: isPositive ? AppColors.accentGreen : AppColors.error,
                ),
                const SizedBox(width: AppConstants.spaceXS),
                Text('User in The Last Week', style: AppTypography.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
