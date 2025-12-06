import 'package:flutter/material.dart';
import '../config/theme/colors.dart';
import '../config/constants.dart';
import '../widgets/common/custom_app_bar.dart';
import '../widgets/common/section_header.dart';
import '../widgets/common/stat_card.dart';
import '../widgets/cards/balance_card.dart';
import '../widgets/charts/bar_chart_widget.dart';
import '../widgets/transactions/transaction_list.dart';
import '../services/mock_data_service.dart';

/// Home screen - Main dashboard
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.getUserInfo();
    final transactions = MockDataService.getTransactions();
    final weeklyStats = MockDataService.getWeeklyStats();
    final balanceTrend = MockDataService.getBalanceTrend();
    final metrics = MockDataService.getMetrics();

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: CustomAppBar(
        title: 'Dashboard',
        subtitle: 'Welcome back, ${user.name.split(' ')[0]}',
        userInitials: user.profileImage,
        onNotificationTap: () {},
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Balance Card
            BalanceCard(
              balance: user.totalBalance,
              growthPercentage: user.weeklyGrowth,
              trendData: balanceTrend,
            ),

            // Metrics Row
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceM,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: StatCard(
                      title: metrics[0].label,
                      value: metrics[0].value,
                      changePercentage: metrics[0].subtitle,
                      isPositive: true,
                      icon: Icons.arrow_upward,
                    ),
                  ),
                  const SizedBox(width: AppConstants.spaceM),
                  Expanded(
                    child: StatCard(
                      title: metrics[1].label,
                      value: metrics[1].value,
                      changePercentage: metrics[1].subtitle,
                      isPositive: false,
                      icon: Icons.arrow_downward,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppConstants.spaceL),

            // Weekly Statistics
            SectionHeader(
              title: 'Weekly Statistics',
              actionText: 'See All',
              onActionTap: () {},
            ),
            const SizedBox(height: AppConstants.spaceM),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceM,
              ),
              child: Container(
                padding: const EdgeInsets.all(AppConstants.spaceM),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(AppConstants.radiusM),
                  border: Border.all(color: AppColors.borderColor, width: 1),
                ),
                child: BarChartWidget(data: weeklyStats, height: 200),
              ),
            ),

            const SizedBox(height: AppConstants.spaceL),

            // Recent Transactions
            SectionHeader(
              title: 'Recent Transactions',
              actionText: 'See All',
              onActionTap: () {},
            ),
            TransactionList(transactions: transactions, maxItems: 5),

            const SizedBox(height: AppConstants.spaceXL),
          ],
        ),
      ),
    );
  }
}
