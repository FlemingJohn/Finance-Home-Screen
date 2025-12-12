import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/theme/colors.dart';
import '../config/constants.dart';
import '../providers/theme_provider.dart';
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
    final isDark = context.watch<ThemeProvider>().isDarkMode;
    final backgroundColor = isDark
        ? AppColors.primaryBackground
        : AppColorsLight.primaryBackground;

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
              backgroundColor: isDark
                  ? AppColors.cardBackground
                  : AppColorsLight.cardBackground,
              duration: const Duration(seconds: 2),
            ),
          );
        },
        onProfileTap: () {
          // TODO: Navigate to profile
        },
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Hero Header
            WelcomeHeroHeader(userName: user.name),

            // Search Bar
            DashboardSearchBar(
              onTap: () {
                // TODO: Navigate to search screen
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Search functionality coming soon!'),
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: isDark
                        ? AppColors.cardBackground
                        : AppColorsLight.cardBackground,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
            ),

            // Featured Offers Carousel
            FeaturedOffersCarousel(
              offers: featuredOffers.map((offer) {
                return FeaturedOffer(
                  title: offer['title'],
                  description: offer['description'],
                  icon: offer['icon'],
                  gradient: _getOfferGradient(
                    context,
                    featuredOffers.indexOf(offer),
                  ),
                  actionText: offer['actionText'],
                  onTap: () {},
                );
              }).toList(),
            ),

            const SizedBox(height: AppConstants.spaceL),

            // Credit Cards Carousel
            CreditCardsCarousel(
              cards: creditCards.map((card) {
                return CreditCardData(
                  cardNumber: card['cardNumber'],
                  cardHolder: card['cardHolder'],
                  expiryDate: card['expiryDate'],
                  balance: card['balance'],
                  cardType: card['cardType'],
                  gradient: _getCardGradient(
                    context,
                    creditCards.indexOf(card),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: AppConstants.spaceL),

            // Enhanced Quick Actions (Finance-specific)
            const EnhancedQuickActionsCard(),

            const SizedBox(height: AppConstants.spaceL),

            // Insights Carousel
            InsightsCarousel(
              insights: insights.map((insight) {
                return InsightData(
                  title: insight['title'],
                  description: insight['description'],
                  icon: insight['icon'],
                  color: insight['color'],
                  type: _getInsightType(insight['type']),
                );
              }).toList(),
            ),

            const SizedBox(height: AppConstants.spaceL),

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

            // Credit Score Card
            CreditScoreCard(
              score: creditScoreData['score'],
              rating: creditScoreData['rating'],
              change: creditScoreData['change'],
            ),

            const SizedBox(height: AppConstants.spaceL),

            // Investment Portfolio Card
            InvestmentPortfolioCard(
              totalValue: portfolioData['totalValue'],
              todayChange: portfolioData['todayChange'],
              todayChangePercent: portfolioData['todayChangePercent'],
              investments: investmentsList,
            ),

            const SizedBox(height: AppConstants.spaceL),

            // Bills Reminder Card
            BillsReminderCard(
              upcomingBills: billsList,
              totalDue: billsData['totalDue'],
            ),

            const SizedBox(height: AppConstants.spaceL),

            // Spending Insights
            SpendingInsightsCard(
              categories: spendingCategoryList,
              totalSpending: totalSpending,
            ),

            const SizedBox(height: AppConstants.spaceL),

            // Financial Goals
            GoalsCard(goals: goalsList),

            const SizedBox(height: AppConstants.spaceL),

            // Financial Health Score
            FinancialHealthCard(
              healthScore: healthData['score'],
              healthFactors: healthData['factors'],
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

            // Activity Feed
            ActivityFeedCard(activities: activityList),

            const SizedBox(height: AppConstants.spaceL),

            // Recent Transactions
            SectionHeader(
              title: 'Recent Transactions',
              actionText: 'See All',
              onActionTap: () {},
            ),
            TransactionList(transactions: transactions, maxItems: 5),

            // Extra padding for floating nav bar
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  // Helper method to get gradient for offers
  Gradient _getOfferGradient(BuildContext context, int index) {
    final isDark = context.read<ThemeProvider>().isDarkMode;
    final gradients = isDark
        ? [
            AppColors.offerGradient1,
            AppColors.offerGradient2,
            AppColors.offerGradient3,
            AppColors.purpleGradient,
            AppColors.accentGradient,
          ]
        : [
            AppColorsLight.offerGradient1,
            AppColorsLight.offerGradient2,
            AppColorsLight.offerGradient3,
            AppColorsLight.purpleGradient,
            AppColorsLight.accentGradient,
          ];
    return gradients[index % gradients.length];
  }

  // Helper method to get gradient for credit cards
  Gradient _getCardGradient(BuildContext context, int index) {
    final isDark = context.read<ThemeProvider>().isDarkMode;
    final gradients = isDark
        ? [
            AppColors.cardGradient1,
            AppColors.cardGradient2,
            AppColors.cardGradient3,
            AppColors.cardGradient4,
          ]
        : [
            AppColorsLight.cardGradient1,
            AppColorsLight.cardGradient2,
            AppColorsLight.cardGradient3,
            AppColorsLight.cardGradient4,
          ];
    return gradients[index % gradients.length];
  }

  // Helper method to get insight type
  InsightType _getInsightType(String type) {
    switch (type) {
      case 'success':
        return InsightType.success;
      case 'warning':
        return InsightType.warning;
      case 'info':
        return InsightType.info;
      case 'tip':
        return InsightType.tip;
      default:
        return InsightType.info;
    }
  }
}
