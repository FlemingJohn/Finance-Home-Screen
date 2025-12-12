import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';
import '../../providers/theme_provider.dart';

/// Hero header welcome section integrated into screen
class WelcomeHeroHeader extends StatelessWidget {
  final String userName;
  final String? motivationalMessage;

  const WelcomeHeroHeader({
    super.key,
    required this.userName,
    this.motivationalMessage,
  });

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else if (hour < 21) {
      return 'Good Evening';
    } else {
      return 'Good Night';
    }
  }

  IconData _getGreetingIcon() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return Icons.wb_sunny;
    } else if (hour < 17) {
      return Icons.wb_sunny_outlined;
    } else if (hour < 21) {
      return Icons.nights_stay_outlined;
    } else {
      return Icons.bedtime;
    }
  }

  String _getMotivationalMessage() {
    if (motivationalMessage != null) return motivationalMessage!;

    final messages = [
      'Your financial journey looks great today!',
      'Keep up the excellent money management!',
      'You\'re doing amazing with your finances!',
      'Smart spending leads to bright futures!',
      'Every penny saved is a penny earned!',
    ];

    final index = DateTime.now().day % messages.length;
    return messages[index];
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeProvider>().isDarkMode;
    final textPrimary = isDark
        ? AppColors.textPrimary
        : AppColorsLight.textPrimary;
    final textSecondary = isDark
        ? AppColors.textSecondary
        : AppColorsLight.textSecondary;
    final accentYellow = isDark
        ? AppColors.accentYellow
        : AppColorsLight.accentYellow;
    final accentGreen = isDark
        ? AppColors.accentGreen
        : AppColorsLight.accentGreen;
    final backgroundColor = isDark
        ? AppColors.primaryBackground
        : AppColorsLight.primaryBackground;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        AppConstants.spaceL,
        AppConstants.spaceXL,
        AppConstants.spaceL,
        AppConstants.spaceXL,
      ),
      decoration: BoxDecoration(color: backgroundColor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting with icon
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [accentYellow, accentGreen],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: accentYellow.withOpacity(0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  _getGreetingIcon(),
                  size: 24,
                  color: isDark ? AppColors.primaryBackground : Colors.white,
                ),
              ),
              const SizedBox(width: AppConstants.spaceM),
              Text(
                _getGreeting(),
                style: AppTypography.h4.copyWith(
                  color: textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppConstants.spaceM),

          // Large welcome text
          Text(
            userName,
            style: AppTypography.display2.copyWith(
              color: textPrimary,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),

          const SizedBox(height: AppConstants.spaceS),

          // Motivational message
          Row(
            children: [
              Icon(Icons.auto_awesome, size: 16, color: accentYellow),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  _getMotivationalMessage(),
                  style: AppTypography.bodyMedium.copyWith(
                    color: textSecondary,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppConstants.spaceM),

          // Subtle divider
          Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  accentYellow.withOpacity(0.3),
                  accentGreen.withOpacity(0.3),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
