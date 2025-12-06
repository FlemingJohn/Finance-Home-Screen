import 'package:flutter/material.dart';
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';
import '../../services/format_service.dart';
import '../charts/circular_chart_widget.dart';
import '../../models/chart_data.dart';

/// Profit card widget with circular chart
class ProfitCard extends StatelessWidget {
  final double totalProfit;
  final List<CircularChartSegment> segments;
  final VoidCallback? onTap;

  const ProfitCard({
    super.key,
    required this.totalProfit,
    required this.segments,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.all(AppConstants.spaceM),
        padding: const EdgeInsets.all(AppConstants.spaceL),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppConstants.radiusL),
          border: Border.all(color: AppColors.borderColor, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Monthly Profits', style: AppTypography.h3),
            const SizedBox(height: AppConstants.spaceL),
            Center(
              child: CircularChartWidget(
                segments: segments,
                size: 220,
                centerValue: FormatService.formatCompactCurrency(totalProfit),
                centerLabel: 'Total',
              ),
            ),
            const SizedBox(height: AppConstants.spaceL),
            ChartLegend(segments: segments),
          ],
        ),
      ),
    );
  }
}
