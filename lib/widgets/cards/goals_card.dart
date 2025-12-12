import 'package:flutter/material.dart';
import '../../config/theme/colors.dart';
import '../../config/theme/typography.dart';
import '../../config/constants.dart';
import '../../services/format_service.dart';

/// Financial goal model
class FinancialGoal {
  final String name;
  final IconData icon;
  final double currentAmount;
  final double targetAmount;
  final Color color;
  final DateTime deadline;

  FinancialGoal({
    required this.name,
    required this.icon,
    required this.currentAmount,
    required this.targetAmount,
    required this.color,
    required this.deadline,
  });

  double get progress => currentAmount / targetAmount;
  int get daysRemaining => deadline.difference(DateTime.now()).inDays;
}

/// Goals card showing financial goals progress
class GoalsCard extends StatelessWidget {
  final List<FinancialGoal> goals;

  const GoalsCard({super.key, required this.goals});

  @override
  Widget build(BuildContext context) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Financial Goals', style: AppTypography.h3),
              TextButton(
                onPressed: () {},
                child: Text(
                  'View All',
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.accentYellow,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spaceM),
          ...goals.map((goal) => _buildGoalItem(goal)),
        ],
      ),
    );
  }

  Widget _buildGoalItem(FinancialGoal goal) {
    final progressPercentage = (goal.progress * 100).clamp(0, 100);

    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.spaceM),
      padding: const EdgeInsets.all(AppConstants.spaceM),
      decoration: BoxDecoration(
        color: AppColors.surfaceBackground,
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
        border: Border.all(color: goal.color.withOpacity(0.2), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [goal.color, goal.color.withOpacity(0.7)],
                  ),
                  borderRadius: BorderRadius.circular(AppConstants.radiusM),
                ),
                child: Icon(
                  goal.icon,
                  color: AppColors.primaryBackground,
                  size: AppConstants.iconM,
                ),
              ),
              const SizedBox(width: AppConstants.spaceM),
              // Goal name and deadline
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(goal.name, style: AppTypography.h4),
                    const SizedBox(height: 2),
                    Text(
                      '${goal.daysRemaining} days remaining',
                      style: AppTypography.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              // Progress percentage
              Text(
                '${progressPercentage.toStringAsFixed(0)}%',
                style: AppTypography.h3.copyWith(color: goal.color),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spaceM),
          // Progress bar
          Stack(
            children: [
              Container(
                height: 8,
                decoration: BoxDecoration(
                  color: AppColors.primaryBackground,
                  borderRadius: BorderRadius.circular(AppConstants.radiusS),
                ),
              ),
              FractionallySizedBox(
                widthFactor: goal.progress.clamp(0.0, 1.0),
                child: Container(
                  height: 8,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [goal.color, goal.color.withOpacity(0.7)],
                    ),
                    borderRadius: BorderRadius.circular(AppConstants.radiusS),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spaceS),
          // Amount progress
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                FormatService.formatCurrency(goal.currentAmount),
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                FormatService.formatCurrency(goal.targetAmount),
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
