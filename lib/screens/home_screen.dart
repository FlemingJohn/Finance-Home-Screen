import 'package:flutter/material.dart';
import '../config/theme/colors.dart';
import '../config/constants.dart';
import '../widgets/common/custom_app_bar.dart';
import '../widgets/common/section_header.dart';
import '../widgets/common/stat_card.dart';
import '../widgets/common/dashboard_search_bar.dart';
import '../widgets/cards/financial_health_card.dart';
import '../widgets/cards/enhanced_quick_actions_card.dart';
import '../widgets/cards/credit_score_card.dart';
import '../widgets/cards/investment_portfolio_card.dart';
import '../widgets/cards/bills_reminder_card.dart';
import '../widgets/cards/spending_insights_card.dart';
import '../widgets/cards/goals_card.dart';
import '../widgets/cards/activity_feed_card.dart';
import '../widgets/charts/bar_chart_widget.dart';
import '../widgets/transactions/transaction_list.dart';
import '../services/mock_data_service.dart';
import '../widgets/carousels/featured_offers_carousel.dart';
import '../widgets/carousels/credit_cards_carousel.dart';
import '../widgets/carousels/insights_carousel.dart';
import '../widgets/cards/welcome_message_card.dart';

/// Home screen - Main dashboard with comprehensive finance feed
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // App is dark-only
    final backgroundColor = AppColors.primaryBackground;

    final user = MockDataService.getUserInfo();
    final transactions = MockDataService.getTransactions();
    final weeklyStats = MockDataService.getWeeklyStats();
    final metrics = MockDataService.getMetrics();
    final healthData = MockDataService.getFinancialHealth();

    // New finance-specific data
    final creditScoreData = MockDataService.getCreditScore();
    final portfolioData = MockDataService.getInvestmentPortfolio();
    final billsData = MockDataService.getUpcomingBills();
    final spendingCategories = MockDataService.getSpendingCategories();
    final goalsData = MockDataService.getFinancialGoals();
    final activityData = MockDataService.getActivityFeed();

    // Carousel data
    final featuredOffers = MockDataService.getFeaturedOffers();
    final creditCards = MockDataService.getMultipleCreditCards();
    final insights = MockDataService.getPersonalizedInsights();

    // Convert spending categories
    final spendingCategoryList = spendingCategories.map((cat) {
      return SpendingCategory(
        name: cat['name'],
        icon: cat['icon'],
        amount: cat['amount'],
        percentage: cat['percentage'],
        color: cat['color'],
      );
    }).toList();

    final totalSpending = spendingCategories.fold<double>(
      0,
      (sum, cat) => sum + (cat['amount'] as double),
    );

    // Convert goals data
    final goalsList = goalsData.map((goal) {
      return FinancialGoal(
        name: goal['name'],
        icon: goal['icon'],
        currentAmount: goal['currentAmount'],
        targetAmount: goal['targetAmount'],
        color: goal['color'],
        deadline: goal['deadline'],
      );
    }).toList();

    // Convert activity data
    final activityList = activityData.map((activity) {
      return ActivityItem(
        title: activity['title'],
        description: activity['description'],
        timestamp: activity['timestamp'],
        type: ActivityType.values.firstWhere(
          (e) => e.toString().split('.').last == activity['type'],
        ),
        icon: activity['icon'],
        color: activity['color'],
      );
    }).toList();

    // Convert investment data
    final investmentsList = (portfolioData['investments'] as List).map((inv) {
      return Investment(
        symbol: inv['symbol'],
        name: inv['name'],
        shares: inv['shares'],
        value: inv['value'],
        changePercent: inv['changePercent'],
      );
    }).toList();

    // Convert bills data
    final billsList = (billsData['bills'] as List).map((bill) {
      return Bill(
        name: bill['name'],
        amount: bill['amount'],
        dueDate: bill['dueDate'],
        icon: bill['icon'],
        color: bill['color'],
        isRecurring: bill['isRecurring'],
      );
    }).toList();

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: CustomAppBar(
        title: 'Dashboard',
        subtitle: 'Welcome back, ${user.name.split(' ')[0]}',
        userInitials: user.profileImage,
        onNotificationTap: () {
          // TODO: Show notifications
        },
        onSearchTap: () {
          // TODO: Implement search functionality
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Search feature coming soon!'),
              behavior: SnackBarBehavior.floating,
              backgroundColor: AppColors.cardBackground,
              duration: const Duration(seconds: 2),
            ),
          );
        },
        onProfileTap: () {
          // TODO: Navigate to profile
        },
      ),
... (truncated)