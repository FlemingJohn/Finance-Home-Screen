import 'package:flutter/material.dart';
import '../config/theme/colors.dart';
import '../config/constants.dart';
import '../widgets/common/custom_app_bar.dart';
import '../widgets/common/section_header.dart';
import '../widgets/cards/profit_card.dart';
import '../widgets/cards/metric_card.dart';
import '../services/mock_data_service.dart';

/// Analytics screen - Profit and metrics view
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.getUserInfo();
    final profitSegments = MockDataService.getProfitBreakdown();
    final totalProfit = profitSegments.fold<double>(
      0,
      (sum, segment) => sum + segment.value,
    );

    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      appBar: CustomAppBar(
        title: 'Analytics',
        subtitle: 'Financial Overview',
        userInitials: user.profileImage,
        onNotificationTap: () {},
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profit Card with Circular Chart
            ProfitCard(totalProfit: totalProfit, segments: profitSegments),

            const SizedBox(height: AppConstants.spaceL),

            // Metrics Section
            SectionHeader(
              title: 'Key Metrics',
              actionText: 'View Details',
              onActionTap: () {},
            ),

            const SizedBox(height: AppConstants.spaceM),

            // Metrics Grid
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceM,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: MetricCard(
                          label: 'Profit Margin',
                          value: '60%',
                          subtitle: '+2.5%',
                          icon: Icons.trending_up,
                          color: AppColors.accentGreen,
                        ),
                      ),
                      const SizedBox(width: AppConstants.spaceM),
                      Expanded(
                        child: MetricCard(
                          label: 'Sales Growth',
                          value: '24%',
                          subtitle: '+1.2%',
                          icon: Icons.show_chart,
                          color: AppColors.accentYellow,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.spaceM),
                  Row(
                    children: [
                      Expanded(
                        child: MetricCard(
                          label: 'Earning Rates',
                          value: '16%',
                          subtitle: '-0.8%',
                          icon: Icons.account_balance_wallet,
                          color: AppColors.accentPurple,
                        ),
                      ),
                      const SizedBox(width: AppConstants.spaceM),
                      Expanded(
                        child: MetricCard(
                          label: 'Total Revenue',
                          value: '\$125K',
                          subtitle: '+8.3%',
                          icon: Icons.attach_money,
                          color: AppColors.accentBlue,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppConstants.spaceL),

            // Recent Sales Section
            SectionHeader(
              title: 'Recent Sales',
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
                child: Column(
                  children: MockDataService.getRecentOrders().map((order) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppConstants.spaceS,
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: AppColors.accentGreen.withValues(
                              alpha: 0.2,
                            ),
                            child: Text(
                              order['avatar'] as String,
                              style: const TextStyle(
                                color: AppColors.accentGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: AppConstants.spaceM),
                          Expanded(
                            child: Text(
                              order['name'] as String,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Text(
                            '\$${order['amount']}',
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            const SizedBox(height: AppConstants.spaceXL),
          ],
        ),
      ),
    );
  }
}
