import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';

/// Credit score card with animated gauge
class CreditScoreCard extends StatefulWidget {
  final int score;
  final String rating;
  final int change;

  const CreditScoreCard({
    super.key,
    required this.score,
    required this.rating,
    required this.change,
  });

  @override
  State<CreditScoreCard> createState() => _CreditScoreCardState();
}

class _CreditScoreCardState extends State<CreditScoreCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0,
      end: widget.score / 850,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _getScoreColor() {
    if (widget.score >= 750) return AppColors.accentGreen;
    if (widget.score >= 650) return AppColors.accentYellow;
    return AppColors.error;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppConstants.spaceM),
      padding: const EdgeInsets.all(AppConstants.spaceL),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [const Color(0xFF2D2D2D), const Color(0xFF1F1F1F)],
        ),
        borderRadius: BorderRadius.circular(AppConstants.radiusL),
        border: Border.all(
          color: _getScoreColor().withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: _getScoreColor().withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Credit Score',
                    style: AppTypography.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        widget.rating,
                        style: AppTypography.h3.copyWith(
                          color: _getScoreColor(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: widget.change >= 0
                              ? AppColors.accentGreen.withOpacity(0.1)
                              : AppColors.error.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(
                            AppConstants.radiusS,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              widget.change >= 0
                                  ? Icons.arrow_upward
                                  : Icons.arrow_downward,
                              size: 12,
                              color: widget.change >= 0
                                  ? AppColors.accentGreen
                                  : AppColors.error,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${widget.change.abs()}',
                              style: AppTypography.caption.copyWith(
                                color: widget.change >= 0
                                    ? AppColors.accentGreen
                                    : AppColors.error,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Icon(Icons.shield_outlined, color: _getScoreColor(), size: 32),
            ],
          ),
          const SizedBox(height: AppConstants.spaceL),
          // Animated gauge
          Center(
            child: SizedBox(
              width: 200,
              height: 200,
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return CustomPaint(
                    painter: CreditScoreGaugePainter(
                      progress: _animation.value,
                      score: (widget.score * _animation.value).toInt(),
                      color: _getScoreColor(),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: AppConstants.spaceM),
          // Score range indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildRangeIndicator('Poor', 300, 579, AppColors.error),
              _buildRangeIndicator('Fair', 580, 669, AppColors.warning),
              _buildRangeIndicator('Good', 670, 739, AppColors.accentYellow),
              _buildRangeIndicator(
                'Excellent',
                740,
                850,
                AppColors.accentGreen,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRangeIndicator(String label, int min, int max, Color color) {
    final isActive = widget.score >= min && widget.score <= max;
    return Column(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: isActive ? color : AppColors.textTertiary,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTypography.caption.copyWith(
            color: isActive ? color : AppColors.textTertiary,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}

class CreditScoreGaugePainter extends CustomPainter {
  final double progress;
  final int score;
  final Color color;

  CreditScoreGaugePainter({
    required this.progress,
    required this.score,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 20;

    // Background arc
    final backgroundPaint = Paint()
      ..color = const Color(0xFF1F1F1F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi * 0.75,
      math.pi * 1.5,
      false,
      backgroundPaint,
    );

    // Progress arc with gradient
    final progressPaint = Paint()
      ..shader = LinearGradient(
        colors: [color.withOpacity(0.5), color],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi * 0.75,
      math.pi * 1.5 * progress,
      false,
      progressPaint,
    );

    // Score text
    final textPainter = TextPainter(
      text: TextSpan(
        text: score.toString(),
        style: TextStyle(
          color: Colors.white,
          fontSize: 48,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        center.dx - textPainter.width / 2,
        center.dy - textPainter.height / 2,
      ),
    );

    // Max score text
    final maxTextPainter = TextPainter(
      text: TextSpan(
        text: '/ 850',
        style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 16),
      ),
      textDirection: TextDirection.ltr,
    );
    maxTextPainter.layout();
    maxTextPainter.paint(
      canvas,
      Offset(center.dx - maxTextPainter.width / 2, center.dy + 20),
    );
  }

  @override
  bool shouldRepaint(CreditScoreGaugePainter oldDelegate) =>
      progress != oldDelegate.progress;
}
