import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';

/// Financial Health Score Card with animated gauge meter
class FinancialHealthCard extends StatelessWidget {
  final int healthScore; // 0-100
  final Map<String, dynamic> healthFactors;

  const FinancialHealthCard({
    super.key,
    required this.healthScore,
    required this.healthFactors,
  });

  Color _getScoreColor(int score) {
    if (score >= 80) return AppColors.accentGreen;
    if (score >= 60) return AppColors.accentYellow;
    if (score >= 40) return const Color(0xFFFF9500); // Orange
    return AppColors.error;
  }

  String _getScoreLabel(int score) {
    if (score >= 80) return 'Excellent';
    if (score >= 60) return 'Good';
    if (score >= 40) return 'Fair';
    return 'Needs Attention';
  }

  @override
  Widget build(BuildContext context) {
    final scoreColor = _getScoreColor(healthScore);
    final scoreLabel = _getScoreLabel(healthScore);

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
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Financial Health',
                    style: AppTypography.h3.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    scoreLabel,
                    style: AppTypography.bodySmall.copyWith(
                      color: scoreColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: scoreColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(Icons.trending_up, color: scoreColor, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '+5',
                      style: AppTypography.caption.copyWith(
                        color: scoreColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppConstants.spaceL),

          // Gauge Meter
          Center(
            child: SizedBox(
              width: 200,
              height: 200,
              child: CustomPaint(
                painter: _GaugePainter(
                  score: healthScore,
                  scoreColor: scoreColor,
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$healthScore',
                        style: AppTypography.h1.copyWith(
                          fontSize: 48,
                          color: scoreColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'out of 100',
                        style: AppTypography.caption.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: AppConstants.spaceL),

          // Health Factors
          Container(
            padding: const EdgeInsets.all(AppConstants.spaceM),
            decoration: BoxDecoration(
              color: AppColors.surfaceBackground,
              borderRadius: BorderRadius.circular(AppConstants.radiusM),
            ),
            child: Column(
              children: [
                _HealthFactorRow(
                  label: 'Savings Rate',
                  value: healthFactors['savingsRate'],
                  icon: Icons.savings_outlined,
                  color: AppColors.accentGreen,
                ),
                const SizedBox(height: AppConstants.spaceM),
                _HealthFactorRow(
                  label: 'Debt-to-Income',
                  value: healthFactors['debtToIncome'],
                  icon: Icons.account_balance_outlined,
                  color: AppColors.accentYellow,
                ),
                const SizedBox(height: AppConstants.spaceM),
                _HealthFactorRow(
                  label: 'Budget Adherence',
                  value: healthFactors['budgetAdherence'],
                  icon: Icons.pie_chart_outline,
                  color: AppColors.accentBlue,
                ),
                const SizedBox(height: AppConstants.spaceM),
                _HealthFactorRow(
                  label: 'Emergency Fund',
                  value: healthFactors['emergencyFund'],
                  icon: Icons.shield_outlined,
                  color: AppColors.accentPurple,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HealthFactorRow extends StatelessWidget {
  final String label;
  final int value; // 0-100
  final IconData icon;
  final Color color;

  const _HealthFactorRow({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: AppConstants.spaceM),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: value / 100,
                  backgroundColor: AppColors.borderColor,
                  valueColor: AlwaysStoppedAnimation<Color>(color),
                  minHeight: 6,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppConstants.spaceM),
        Text(
          '$value%',
          style: AppTypography.bodySmall.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _GaugePainter extends CustomPainter {
  final int score;
  final Color scoreColor;

  _GaugePainter({required this.score, required this.scoreColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 20;
    final strokeWidth = 20.0;

    // Background arc
    final backgroundPaint = Paint()
      ..color = AppColors.borderColor.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi * 0.75, // Start angle (bottom left)
      math.pi * 1.5, // Sweep angle (270 degrees)
      false,
      backgroundPaint,
    );

    // Score arc with gradient
    final scoreAngle = (score / 100) * math.pi * 1.5;

    final scorePaint = Paint()
      ..shader = SweepGradient(
        colors: [scoreColor.withValues(alpha: 0.5), scoreColor],
        startAngle: math.pi * 0.75,
        endAngle: math.pi * 0.75 + scoreAngle,
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi * 0.75,
      scoreAngle,
      false,
      scorePaint,
    );

    // Draw tick marks
    _drawTickMarks(canvas, center, radius, strokeWidth);
  }

  void _drawTickMarks(
    Canvas canvas,
    Offset center,
    double radius,
    double strokeWidth,
  ) {
    final tickPaint = Paint()
      ..color = AppColors.textSecondary.withValues(alpha: 0.3)
      ..strokeWidth = 2;

    for (int i = 0; i <= 10; i++) {
      final angle = math.pi * 0.75 + (i / 10) * math.pi * 1.5;
      final startRadius = radius - strokeWidth / 2 - 5;
      final endRadius = radius - strokeWidth / 2 - 10;

      final start = Offset(
        center.dx + startRadius * math.cos(angle),
        center.dy + startRadius * math.sin(angle),
      );
      final end = Offset(
        center.dx + endRadius * math.cos(angle),
        center.dy + endRadius * math.sin(angle),
      );

      canvas.drawLine(start, end, tickPaint);
    }
  }

  @override
  bool shouldRepaint(_GaugePainter oldDelegate) {
    return oldDelegate.score != score || oldDelegate.scoreColor != scoreColor;
  }
}
