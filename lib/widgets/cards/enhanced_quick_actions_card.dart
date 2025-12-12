import 'package:flutter/material.dart';
import 'dart:ui';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';

/// Enhanced quick actions card with glassmorphism and animations
class EnhancedQuickActionsCard extends StatelessWidget {
  const EnhancedQuickActionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppConstants.spaceM),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppConstants.radiusL),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(AppConstants.spaceL),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.1),
                  Colors.white.withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(AppConstants.radiusL),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Quick Actions', style: AppTypography.h3),
                const SizedBox(height: AppConstants.spaceM),
                // First row
                Row(
                  children: [
                    Expanded(
                      child: _QuickActionButton(
                        icon: Icons.send_outlined,
                        label: 'Send Money',
                        gradientColors: const [
                          Color(0xFFB8FF57),
                          Color(0xFF00D4AA),
                        ],
                        onTap: () {},
                      ),
                    ),
                    const SizedBox(width: AppConstants.spaceM),
                    Expanded(
                      child: _QuickActionButton(
                        icon: Icons.call_received_outlined,
                        label: 'Request',
                        gradientColors: const [
                          Color(0xFFF4E04D),
                          Color(0xFFFF9800),
                        ],
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.spaceM),
                // Second row
                Row(
                  children: [
                    Expanded(
                      child: _QuickActionButton(
                        icon: Icons.account_balance_outlined,
                        label: 'Pay Bills',
                        gradientColors: const [
                          Color(0xFF8B7FFF),
                          Color(0xFF6B5FDF),
                        ],
                        onTap: () {},
                      ),
                    ),
                    const SizedBox(width: AppConstants.spaceM),
                    Expanded(
                      child: _QuickActionButton(
                        icon: Icons.qr_code_scanner,
                        label: 'Scan QR',
                        gradientColors: const [
                          Color(0xFFFF6B9E),
                          Color(0xFFFF1744),
                        ],
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.spaceM),
                // Third row
                Row(
                  children: [
                    Expanded(
                      child: _QuickActionButton(
                        icon: Icons.savings_outlined,
                        label: 'Invest',
                        gradientColors: const [
                          Color(0xFF6B9EFF),
                          Color(0xFF4A90E2),
                        ],
                        onTap: () {},
                      ),
                    ),
                    const SizedBox(width: AppConstants.spaceM),
                    Expanded(
                      child: _QuickActionButton(
                        icon: Icons.credit_card_outlined,
                        label: 'Cards',
                        gradientColors: const [
                          Color(0xFFFFB347),
                          Color(0xFFFF8C00),
                        ],
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.spaceM),
                // Fourth row
                Row(
                  children: [
                    Expanded(
                      child: _QuickActionButton(
                        icon: Icons.receipt_long_outlined,
                        label: 'Scan Receipt',
                        gradientColors: const [
                          Color(0xFF00D4AA),
                          Color(0xFF00A896),
                        ],
                        onTap: () {},
                      ),
                    ),
                    const SizedBox(width: AppConstants.spaceM),
                    Expanded(
                      child: _QuickActionButton(
                        icon: Icons.more_horiz,
                        label: 'More',
                        gradientColors: const [
                          Color(0xFF9D9D9D),
                          Color(0xFF6D6D6D),
                        ],
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickActionButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  State<_QuickActionButton> createState() => _QuickActionButtonState();
}

class _QuickActionButtonState extends State<_QuickActionButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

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
    _glowAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              height: 80,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: widget.gradientColors,
                ),
                borderRadius: BorderRadius.circular(AppConstants.radiusM),
                boxShadow: [
                  BoxShadow(
                    color: widget.gradientColors[0].withOpacity(
                      0.3 + (_glowAnimation.value * 0.2),
                    ),
                    blurRadius: 12 + (_glowAnimation.value * 8),
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Shimmer effect
                  Positioned.fill(
                    child: AnimatedOpacity(
                      opacity: _glowAnimation.value * 0.3,
                      duration: const Duration(milliseconds: 150),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.white.withOpacity(0.3),
                              Colors.transparent,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(
                            AppConstants.radiusM,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Content
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(widget.icon, color: Colors.white, size: 28),
                        const SizedBox(height: 6),
                        Text(
                          widget.label,
                          style: AppTypography.bodySmall.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
