import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../config/theme/colors.dart';
import '../config/theme/typography.dart';
import '../config/constants.dart';
import '../widgets/common/custom_app_bar.dart';
import '../widgets/transactions/transaction_item.dart';
import '../services/mock_data_service.dart';
import '../models/transaction.dart';

/// Transactions screen - Full transaction history with modern design
class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Income', 'Expenses', 'This Month'];

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.getUserInfo();
    final transactions = MockDataService.getTransactions();

    // Group transactions by date
    final groupedTransactions = _groupTransactionsByDate(transactions);

    // Calculate totals
    final totalIncome = transactions
        .where((t) => t.type == TransactionType.income)
        .fold<double>(0, (sum, t) => sum + t.amount);
    final totalExpenses = transactions
        .where((t) => t.type == TransactionType.expense)
        .fold<double>(0, (sum, t) => sum + t.amount.abs());

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: CustomAppBar(
        title: 'Transactions',
        subtitle: 'Track your spending',
        userInitials: user.profileImage,
        onNotificationTap: () {},
      ),
      body: Column(
        children: [
          const SizedBox(height: AppConstants.spaceM),

          // Monthly Summary Card
          _MonthlySummaryCard(
            totalIncome: totalIncome,
            totalExpenses: totalExpenses,
          ),

          const SizedBox(height: AppConstants.spaceL),

          // Filter Chips
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spaceM,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _filters.map((filter) {
                  return Padding(
                    padding: const EdgeInsets.only(right: AppConstants.spaceS),
                    child: _FilterChip(
                      label: filter,
                      isSelected: _selectedFilter == filter,
                      onTap: () {
                        setState(() {
                          _selectedFilter = filter;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          const SizedBox(height: AppConstants.spaceM),

          // Grouped Transaction List
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 90),
              child: ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: groupedTransactions.length,
                itemBuilder: (context, index) {
                  final group = groupedTransactions[index];
                  return _TransactionGroup(
                    dateLabel: group['label'] as String,
                    transactions: group['transactions'] as List<Transaction>,
                    totalAmount: group['total'] as double,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> _groupTransactionsByDate(
    List<Transaction> transactions,
  ) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    final Map<String, List<Transaction>> grouped = {};

    for (var transaction in transactions) {
      final transactionDate = DateTime(
        transaction.date.year,
        transaction.date.month,
        transaction.date.day,
      );

      String label;
      if (transactionDate == today) {
        label = 'Today';
      } else if (transactionDate == yesterday) {
        label = 'Yesterday';
      } else {
        label = DateFormat('MMMM dd, yyyy').format(transaction.date);
      }

      grouped.putIfAbsent(label, () => []);
      grouped[label]!.add(transaction);
    }

    // Convert to list and calculate totals
    return grouped.entries.map((entry) {
      final total = entry.value.fold<double>(0, (sum, t) => sum + t.amount);
      return {'label': entry.key, 'transactions': entry.value, 'total': total};
    }).toList();
  }
}

class _MonthlySummaryCard extends StatelessWidget {
  final double totalIncome;
  final double totalExpenses;

  const _MonthlySummaryCard({
    required this.totalIncome,
    required this.totalExpenses,
  });

  @override
  Widget build(BuildContext context) {
    final netAmount = totalIncome - totalExpenses;
    final isPositive = netAmount >= 0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppConstants.spaceM),
      padding: const EdgeInsets.all(AppConstants.spaceL),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.accentBlue,
            AppColors.accentBlue.withValues(alpha: 0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppConstants.radiusL),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentBlue.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'This Month',
            style: AppTypography.bodySmall.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '\$${netAmount.abs().toStringAsFixed(2)}',
                      style: AppTypography.h1.copyWith(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          isPositive ? Icons.trending_up : Icons.trending_down,
                          color: Colors.white.withValues(alpha: 0.9),
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isPositive ? 'Net Positive' : 'Net Negative',
                          style: AppTypography.caption.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spaceL),
          Row(
            children: [
              Expanded(
                child: _SummaryItem(
                  icon: Icons.arrow_downward,
                  label: 'Income',
                  amount: totalIncome,
                  color: AppColors.accentGreen,
                ),
              ),
              const SizedBox(width: AppConstants.spaceL),
              Expanded(
                child: _SummaryItem(
                  icon: Icons.arrow_upward,
                  label: 'Expenses',
                  amount: totalExpenses,
                  color: AppColors.error,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final double amount;
  final Color color;

  const _SummaryItem({
    required this.icon,
    required this.label,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spaceM),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(AppConstants.radiusM),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(icon, color: Colors.white, size: 14),
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTypography.caption.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: AppTypography.h3.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _TransactionGroup extends StatelessWidget {
  final String dateLabel;
  final List<Transaction> transactions;
  final double totalAmount;

  const _TransactionGroup({
    required this.dateLabel,
    required this.transactions,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.spaceM,
            vertical: AppConstants.spaceS,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                dateLabel,
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                totalAmount >= 0
                    ? '+\$${totalAmount.toStringAsFixed(2)}'
                    : '-\$${totalAmount.abs().toStringAsFixed(2)}',
                style: AppTypography.bodySmall.copyWith(
                  color: totalAmount >= 0
                      ? AppColors.accentGreen
                      : AppColors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        ...transactions.map((transaction) {
          return TransactionItem(transaction: transaction);
        }),
        const SizedBox(height: AppConstants.spaceS),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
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
      ),
    );
  }
}
