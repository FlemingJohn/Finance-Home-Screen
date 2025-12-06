import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../models/chart_data.dart';

/// Line chart widget for displaying trends
class LineChartWidget extends StatelessWidget {
  final List<LineChartDataPoint> data;
  final Color lineColor;
  final Color gradientStartColor;
  final Color gradientEndColor;
  final double height;
  final bool showGrid;

  const LineChartWidget({
    super.key,
    required this.data,
    this.lineColor = AppColors.accentGreen,
    this.gradientStartColor = AppColors.accentGreen,
    this.gradientEndColor = Colors.transparent,
    this.height = 120,
    this.showGrid = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: showGrid),
          titlesData: FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: data.map((point) => FlSpot(point.x, point.y)).toList(),
              isCurved: true,
              color: lineColor,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    gradientStartColor.withValues(alpha: 0.3),
                    gradientEndColor.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ],
          lineTouchData: LineTouchData(
            enabled: true,
            touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (List<LineBarSpot> touchedSpots) {
                return touchedSpots.map((spot) {
                  return LineTooltipItem(
                    '\$${spot.y.toStringAsFixed(0)}',
                    AppTypography.caption.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }).toList();
              },
            ),
          ),
        ),
      ),
    );
  }
}
