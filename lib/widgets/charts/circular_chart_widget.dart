import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../config/theme/typography.dart';
import '../../models/chart_data.dart';
import '../../config/constants.dart';

/// Circular chart widget for displaying percentage breakdowns
class CircularChartWidget extends StatelessWidget {
  final List<CircularChartSegment> segments;
  final double size;
  final String centerValue;
  final String? centerLabel;

  const CircularChartWidget({
    super.key,
    required this.segments,
    this.size = 200,
    required this.centerValue,
    this.centerLabel,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              sectionsSpace: 4,
              centerSpaceRadius: size * 0.35,
              sections: segments.map((segment) {
                return PieChartSectionData(
                  value: segment.percentage,
                  color: segment.color,
                  title: '',
                  radius: 40,
                  borderSide: BorderSide.none,
                );
              }).toList(),
              pieTouchData: PieTouchData(
                touchCallback: (FlTouchEvent event, pieTouchResponse) {},
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                centerValue,
                style: AppTypography.display3.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (centerLabel != null)
                Text(centerLabel!, style: AppTypography.caption),
            ],
          ),
        ],
      ),
    );
  }
}

/// Chart legend widget
class ChartLegend extends StatelessWidget {
  final List<CircularChartSegment> segments;

  const ChartLegend({super.key, required this.segments});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: segments.map((segment) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: AppConstants.spaceXS),
          child: Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: segment.color,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: AppConstants.spaceS),
              Expanded(
                child: Text(segment.label, style: AppTypography.bodySmall),
              ),
              Text(
                '${segment.percentage.toStringAsFixed(0)}%',
                style: AppTypography.bodySmall.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
