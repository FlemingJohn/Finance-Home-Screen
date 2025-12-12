import 'package:flutter/material.dart';
import '../config/theme/colors.dart';
import '../config/constants.dart';
import '../widgets/common/custom_app_bar.dart';
import '../widgets/common/section_header.dart';
import '../widgets/cards/profit_card.dart';
import '../widgets/cards/enhanced_metric_card.dart';
import '../widgets/charts/area_chart_widget.dart';
import '../services/mock_data_service.dart';

/// Analytics screen - Profit and metrics view
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockDataService.getUserInfo();
    final profitSegments = MockDataService.getProfitBreakdown();
    final trendData = MockDataService.getMetricTrendData();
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

            // Revenue Trend Area Chart
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceM,
              ),
              child: AreaChartWidget(
                data: MockDataService.getRevenueTrend(),
                title: 'Revenue Trend (30 Days)',
                lineColor: AppColors.accentBlue,
                gradientStartColor: AppColors.accentBlue,
                height: 180,
                xAxisLabels: [
                  'W1',
                  '',
                  '',
                  '',
                  '',
                  '',
                  '',
                  'W2',
                  '',
                  '',
                  '',
                  '',
                  '',
                  '',
                  'W3',
                  '',
                  '',
                  '',
                  '',
                  '',
                  '',
                  'W4',
                  '',
                  '',
                  '',
                  '',
                  '',
                  '',
                  '',
                  '',
                  '',
                ],
              ),
            ),

            const SizedBox(height: AppConstants.spaceL),

            // Metrics Section
            SectionHeader(
              title: 'Key Metrics',
              actionText: 'View Details',
              onActionTap: () {},
            ),

            const SizedBox(height: AppConstants.spaceM),

            // Enhanced Metrics Grid
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceM,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: EnhancedMetricCard(
                          label: 'Profit Margin',
                          value: '60%',
                          subtitle: '+2.5%',
                          icon: Icons.trending_up,
                          color: AppColors.accentGreen,
                          trendData: trendData['profitMargin'],
                          progressValue: 60,
                          comparisonText: 'vs Last Month',
                          isPositive: true,
                          onTap: () {},
                        ),
                      ),
                      const SizedBox(width: AppConstants.spaceM),
                      Expanded(
                        child: EnhancedMetricCard(
                          label: 'Sales Growth',
                          value: '24%',
                          subtitle: '+1.2%',
                          icon: Icons.show_chart,
                          color: AppColors.accentYellow,
                          trendData: trendData['salesGrowth'],
                          progressValue: 24,
                          comparisonText: 'vs Last Month',
                          isPositive: true,
                          onTap: () {},
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.spaceM),
                  Row(
                    children: [
                      Expanded(
                        child: EnhancedMetricCard(
                          label: 'Earning Rates',
                          value: '16%',
                          subtitle: '-0.8%',
                          icon: Icons.account_balance_wallet,
                          color: AppColors.error,
                          trendData: trendData['earningRates'],
                          progressValue: 16,
                          comparisonText: 'vs Last Month',
                          isPositive: false,
                          onTap: () {},
                        ),
                      ),
                      const SizedBox(width: AppConstants.spaceM),
                      Expanded(
                        child: EnhancedMetricCard(
                          label: 'Total Revenue',
                          value: '\$125K',
                          subtitle: '+8.3%',
                          icon: Icons.attach_money,
                          color: AppColors.accentBlue,
                          trendData: trendData['totalRevenue'],
                          progressValue: 85,
                          comparisonText: 'vs Last Month',
                          isPositive: true,
                          onTap: () {},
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

            // Enhanced Sales List
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceM,
              ),
              child: Column(
                children: MockDataService.getRecentOrders().map((order) {
                  final colors = [
                    AppColors.accentGreen,
                    AppColors.accentBlue,
                    AppColors.accentPurple,
                    AppColors.accentYellow,
                    const Color(0xFFFF6B6B),
                  ];
                  final index = MockDataService.getRecentOrders().indexOf(
                    order,
                  );
                  final color = colors[index % colors.length];

                  return Container(
                    margin: const EdgeInsets.only(bottom: AppConstants.spaceS),
                    padding: const EdgeInsets.all(AppConstants.spaceM),
                    decoration: BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(AppConstants.radiusM),
                      border: Border.all(
                        color: AppColors.borderColor.withValues(alpha: 0.5),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        // Gradient Avatar
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [color, color.withValues(alpha: 0.7)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              order['avatar'] as String,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppConstants.spaceM),

                        // Name and Time
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                order['name'] as String,
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    Icons.access_time,
                                    size: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    _getTimeAgo(order['date'] as DateTime),
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Amount and Status
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '\$${order['amount']}',
                              style: TextStyle(
                                color: color,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.accentGreen.withValues(
                                  alpha: 0.15,
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'Completed',
                                style: TextStyle(
                                  color: AppColors.accentGreen,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            // Extra padding for floating nav bar
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  String _getTimeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
}
