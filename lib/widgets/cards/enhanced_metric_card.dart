import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:math' as math;
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';

/// Enhanced metric card with sparkline, progress ring, and interactive features
class EnhancedMetricCard extends StatefulWidget {
  final String label;
  final String value;
  final String? subtitle;
  final IconData? icon;
  final Color? color;
  final List<double>? trendData; // For sparkline
  final double? progressValue; // 0-100 for progress ring
  final String? comparisonText; // "vs Last Month"
  final bool isPositive; // For color coding
  final VoidCallback? onTap;

  const EnhancedMetricCard({
    super.key,
    required this.label,
    required this.value,
    this.subtitle,
    this.icon,
    this.color,
    this.trendData,
    this.progressValue,
    this.comparisonText,
    this.isPositive = true,
    this.onTap,
  });

  @override
  State<EnhancedMetricCard> createState() => _EnhancedMetricCardState();
}

class _EnhancedMetricCardState extends State<EnhancedMetricCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
    _controller.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _controller.reverse();
    widget.onTap?.call();
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final accentColor =
        widget.color ??
        (widget.isPositive ? AppColors.accentGreen : AppColors.error);

    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          padding: const EdgeInsets.all(AppConstants.spaceM),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppConstants.radiusM),
            border: Border.all(
              color: _isPressed
                  ? accentColor.withValues(alpha: 0.5)
                  : AppColors.borderColor,
              width: _isPressed ? 2 : 1,
            ),
            boxShadow: _isPressed
                ? [
                    BoxShadow(
                      color: accentColor.withValues(alpha: 0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon with progress ring
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (widget.icon != null)
                    widget.progressValue != null
                        ? _buildProgressRing(accentColor)
                        : _buildSimpleIcon(accentColor),

                  // Comparison badge
                  if (widget.comparisonText != null)
                    _buildComparisonBadge(accentColor),
                ],
              ),

              const SizedBox(height: AppConstants.spaceM),

              // Label
              Text(
                widget.label,
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: AppConstants.spaceXS),

              // Value
              Text(
                widget.value,
                style: AppTypography.h2.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              // Subtitle with color coding
              if (widget.subtitle != null) ...[
                const SizedBox(height: AppConstants.spaceXS),
                Row(
                  children: [
                    Icon(
                      widget.isPositive
                          ? Icons.trending_up
                          : Icons.trending_down,
                      size: 14,
                      color: accentColor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      widget.subtitle!,
                      style: AppTypography.caption.copyWith(
                        color: accentColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],

              // Mini sparkline
              if (widget.trendData != null && widget.trendData!.isNotEmpty) ...[
                const SizedBox(height: AppConstants.spaceS),
                _buildSparkline(accentColor),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSimpleIcon(Color accentColor) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spaceS),
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppConstants.radiusS),
      ),
      child: Icon(widget.icon, size: AppConstants.iconM, color: accentColor),
    );
  }

  Widget _buildProgressRing(Color accentColor) {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Progress ring
          CustomPaint(
            size: const Size(48, 48),
            painter: _ProgressRingPainter(
              progress: widget.progressValue! / 100,
              color: accentColor,
            ),
          ),
          // Icon
          Icon(widget.icon, size: 20, color: accentColor),
        ],
      ),
    );
  }

  Widget _buildComparisonBadge(Color accentColor) {
    return Flexible(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: accentColor.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.isPositive ? Icons.arrow_upward : Icons.arrow_downward,
              size: 10,
              color: accentColor,
            ),
            const SizedBox(width: 2),
            Flexible(
              child: Text(
                widget.comparisonText!,
                style: AppTypography.caption.copyWith(
                  color: accentColor,
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSparkline(Color accentColor) {
    return SizedBox(
      height: 30,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          minY: widget.trendData!.reduce(math.min) * 0.9,
          maxY: widget.trendData!.reduce(math.max) * 1.1,
          lineBarsData: [
            LineChartBarData(
              spots: widget.trendData!
                  .asMap()
                  .entries
                  .map((e) => FlSpot(e.key.toDouble(), e.value))
                  .toList(),
              isCurved: true,
              color: accentColor,
              barWidth: 2,
              isStrokeCapRound: true,
              dotData: FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    accentColor.withValues(alpha: 0.3),
                    accentColor.withValues(alpha: 0.0),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
          lineTouchData: LineTouchData(enabled: false),
        ),
      ),
    );
  }
}

class _ProgressRingPainter extends CustomPainter {
  final double progress;
  final Color color;

  _ProgressRingPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;
    final strokeWidth = 3.0;

    // Background circle
    final backgroundPaint = Paint()
      ..color = color.withValues(alpha: 0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2, // Start at top
      2 * math.pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_ProgressRingPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
