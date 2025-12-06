import 'package:flutter/material.dart';
import '../config/theme/colors.dart';
import '../config/theme/typography.dart';
import '../config/constants.dart';
import '../widgets/common/custom_app_bar.dart';
import '../widgets/transactions/transaction_list.dart';
import '../services/mock_data_service.dart';

/// Transactions screen - Full transaction history
class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.getUserInfo();
    final transactions = MockDataService.getTransactions();

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: CustomAppBar(
        title: 'Transactions',
        subtitle: 'All your transactions',
        userInitials: user.profileImage,
        onNotificationTap: () {},
      ),
      body: Column(
        children: [
          // Filter Section
          Padding(
            padding: const EdgeInsets.all(AppConstants.spaceM),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.spaceM,
                      vertical: AppConstants.spaceS,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(AppConstants.radiusM),
                      border: Border.all(
                        color: AppColors.borderColor,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.search,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                        const SizedBox(width: AppConstants.spaceS),
                        Text(
                          'Search transactions...',
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: AppConstants.spaceM),
                Container(
                  padding: const EdgeInsets.all(AppConstants.spaceM),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(AppConstants.radiusM),
                    border: Border.all(color: AppColors.borderColor, width: 1),
                  ),
                  child: const Icon(
                    Icons.filter_list,
                    color: AppColors.textPrimary,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),

          // Filter Chips
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spaceM,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(label: 'All', isSelected: true),
                  const SizedBox(width: AppConstants.spaceS),
                  _FilterChip(label: 'Income', isSelected: false),
                  const SizedBox(width: AppConstants.spaceS),
                  _FilterChip(label: 'Expenses', isSelected: false),
                  const SizedBox(width: AppConstants.spaceS),
                  _FilterChip(label: 'This Month', isSelected: false),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppConstants.spaceM),

          // Transactions List
          Expanded(
            child: TransactionList(
              transactions: transactions,
              physics: const AlwaysScrollableScrollPhysics(),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _FilterChip({required this.label, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spaceM,
        vertical: AppConstants.spaceS,
      ),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.accentGreen : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppConstants.radiusS),
        border: Border.all(
          color: isSelected ? AppColors.accentGreen : AppColors.borderColor,
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: AppTypography.bodySmall.copyWith(
          color: isSelected
              ? AppColors.primaryBackground
              : AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
