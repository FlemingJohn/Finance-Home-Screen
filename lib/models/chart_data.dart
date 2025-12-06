import 'package:flutter/material.dart';

/// Bar chart data point
class BarChartDataPoint {
  final String label;
  final double value;
  final Color color;

  BarChartDataPoint({
    required this.label,
    required this.value,
    required this.color,
  });
}

/// Line chart data point
class LineChartDataPoint {
  final double x;
  final double y;

  LineChartDataPoint({required this.x, required this.y});
}

/// Circular chart segment
class CircularChartSegment {
  final String label;
  final double value;
  final double percentage;
  final Color color;

  CircularChartSegment({
    required this.label,
    required this.value,
    required this.percentage,
    required this.color,
  });
}

/// Metric data for display cards
class MetricData {
  final String label;
  final String value;
  final String? subtitle;
  final Color? color;
  final IconData? icon;

  MetricData({
    required this.label,
    required this.value,
    this.subtitle,
    this.color,
    this.icon,
  });
}
