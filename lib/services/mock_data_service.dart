import 'dart:math';
import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../models/card_info.dart';
import '../models/user.dart';
import '../models/chart_data.dart';
import '../config/theme/colors.dart';

/// Service for generating mock data
class MockDataService {
  static final Random _random = Random();

  /// Get mock user data
  static User getUserInfo() {
    return User(
      id: '1',
      name: 'Fleming John',
      email: 'fleming.john@example.com',
      profileImage: 'FJ',
      accountNumber: '9992',
      totalBalance: 54575.00,
      weeklyGrowth: 3.2,
    );
  }

  /// Get mock card data
  static List<CardInfo> getCards() {
    return [
      CardInfo(
        id: '1',
        cardNumber: '4532123456789012',
        cardHolder: 'MARK JOHNSON',
        expiryDate: '12/25',
        cvv: '123',
        cardType: CardType.visa,
        balance: 12450.00,
        cardColor: const Color(0xFF6B5FDF),
      ),
      CardInfo(
        id: '2',
        cardNumber: '5425233430109903',
        cardHolder: 'MARK JOHNSON',
        expiryDate: '08/26',
        cvv: '456',
        cardType: CardType.mastercard,
        balance: 8320.50,
        cardColor: const Color(0xFFFF6B9E),
      ),
    ];
  }

  /// Get mock transactions
  static List<Transaction> getTransactions() {
    final now = DateTime.now();
    return [
      Transaction(
        id: '1',
        title: 'YouTube Music',
        category: 'Entertainment',
        amount: -9.99,
        date: now.subtract(const Duration(hours: 2)),
        type: TransactionType.expense,
        iconPath: 'assets/icons/music.svg',
      ),
      Transaction(
        id: '2',
        title: 'Salary',
        category: 'Income',
        amount: 5200.00,
        date: now.subtract(const Duration(hours: 5)),
        type: TransactionType.income,
        iconPath: 'assets/icons/salary.svg',
      ),
      Transaction(
        id: '3',
        title: 'Grocery Shopping',
        category: 'Shopping',
        amount: -156.80,
        date: now.subtract(const Duration(days: 1, hours: 3)),
        type: TransactionType.expense,
        iconPath: 'assets/icons/shopping.svg',
      ),
      Transaction(
        id: '4',
        title: 'Uber Ride',
        category: 'Transport',
        amount: -24.50,
        date: now.subtract(const Duration(days: 1, hours: 8)),
        type: TransactionType.expense,
        iconPath: 'assets/icons/transport.svg',
      ),
      Transaction(
        id: '5',
        title: 'Freelance Project',
        category: 'Income',
        amount: 850.00,
        date: now.subtract(const Duration(days: 2)),
        type: TransactionType.income,
        iconPath: 'assets/icons/work.svg',
      ),
      Transaction(
        id: '6',
        title: 'Restaurant',
        category: 'Food',
        amount: -67.30,
        date: now.subtract(const Duration(days: 2, hours: 5)),
        type: TransactionType.expense,
        iconPath: 'assets/icons/food.svg',
      ),
      Transaction(
        id: '7',
        title: 'Netflix Subscription',
        category: 'Entertainment',
        amount: -15.99,
        date: now.subtract(const Duration(days: 3)),
        type: TransactionType.expense,
        iconPath: 'assets/icons/entertainment.svg',
      ),
      Transaction(
        id: '8',
        title: 'Supermarket Metro',
        category: 'Shopping',
        amount: -89.45,
        date: now.subtract(const Duration(days: 4)),
        type: TransactionType.expense,
        iconPath: 'assets/icons/shopping.svg',
      ),
    ];
  }

  /// Get weekly statistics for bar chart
  static List<BarChartDataPoint> getWeeklyStats() {
    return [
      BarChartDataPoint(
        label: 'Mon',
        value: 40000,
        color: AppColors.accentGreen,
      ),
      BarChartDataPoint(
        label: 'Tue',
        value: 43500,
        color: AppColors.accentGreen,
      ),
      BarChartDataPoint(
        label: 'Wed',
        value: 35000,
        color: AppColors.accentGreen,
      ),
      BarChartDataPoint(
        label: 'Thu',
        value: 48000,
        color: AppColors.accentGreen,
      ),
      BarChartDataPoint(
        label: 'Fri',
        value: 38000,
        color: AppColors.accentGreen,
      ),
      BarChartDataPoint(
        label: 'Sat',
        value: 32000,
        color: AppColors.accentGreen,
      ),
      BarChartDataPoint(
        label: 'Sun',
        value: 28000,
        color: AppColors.accentGreen,
      ),
    ];
  }

  /// Get balance trend data for line chart
  static List<LineChartDataPoint> getBalanceTrend() {
    return [
      LineChartDataPoint(x: 0, y: 20000),
      LineChartDataPoint(x: 1, y: 22000),
      LineChartDataPoint(x: 2, y: 21500),
      LineChartDataPoint(x: 3, y: 23000),
      LineChartDataPoint(x: 4, y: 22500),
      LineChartDataPoint(x: 5, y: 24000),
      LineChartDataPoint(x: 6, y: 24575),
    ];
  }

  /// Get profit breakdown for circular chart
  static List<CircularChartSegment> getProfitBreakdown() {
    return [
      CircularChartSegment(
        label: 'Profit Margin',
        value: 45360,
        percentage: 60,
        color: AppColors.accentGreen,
      ),
      CircularChartSegment(
        label: 'Sales Growth',
        value: 18144,
        percentage: 24,
        color: AppColors.accentYellow,
      ),
      CircularChartSegment(
        label: 'Earning Rates',
        value: 12096,
        percentage: 16,
        color: AppColors.accentPurple,
      ),
    ];
  }

  /// Get metric data
  static List<MetricData> getMetrics() {
    return [
      MetricData(
        label: 'Income',
        value: '\$102,454',
        subtitle: '+12.5%',
        color: AppColors.accentGreen,
      ),
      MetricData(
        label: 'Expenses',
        value: '\$160,321',
        subtitle: '-8.3%',
        color: AppColors.error,
      ),
      MetricData(
        label: 'Cashback',
        value: '\$3,345',
        subtitle: '+5.2%',
        color: AppColors.accentYellow,
      ),
    ];
  }

  /// Get recent sales/orders
  static List<Map<String, dynamic>> getRecentOrders() {
    final now = DateTime.now();
    return [
      {
        'name': 'Bogdan Nasu',
        'amount': 92.00,
        'date': now.subtract(const Duration(hours: 1)),
        'avatar': 'BN',
      },
      {
        'name': 'Antony Park',
        'amount': 67.50,
        'date': now.subtract(const Duration(hours: 3)),
        'avatar': 'AP',
      },
      {
        'name': 'Ann Morane',
        'amount': 145.00,
        'date': now.subtract(const Duration(hours: 5)),
        'avatar': 'AM',
      },
      {
        'name': 'Anatoly Belk',
        'amount': 342.18,
        'date': now.subtract(const Duration(days: 1)),
        'avatar': 'AB',
      },
      {
        'name': 'Yulia Politichuk',
        'amount': 53.12,
        'date': now.subtract(const Duration(days: 1, hours: 2)),
        'avatar': 'YP',
      },
    ];
  }

  /// Get revenue trend data for area chart (30 days)
  static List<LineChartDataPoint> getRevenueTrend() {
    return [
      LineChartDataPoint(x: 0, y: 15000),
      LineChartDataPoint(x: 1, y: 18000),
      LineChartDataPoint(x: 2, y: 16500),
      LineChartDataPoint(x: 3, y: 19000),
      LineChartDataPoint(x: 4, y: 21000),
      LineChartDataPoint(x: 5, y: 20000),
      LineChartDataPoint(x: 6, y: 22500),
      LineChartDataPoint(x: 7, y: 24000),
      LineChartDataPoint(x: 8, y: 23000),
      LineChartDataPoint(x: 9, y: 25500),
      LineChartDataPoint(x: 10, y: 27000),
      LineChartDataPoint(x: 11, y: 26000),
      LineChartDataPoint(x: 12, y: 28500),
      LineChartDataPoint(x: 13, y: 30000),
      LineChartDataPoint(x: 14, y: 29000),
      LineChartDataPoint(x: 15, y: 31500),
      LineChartDataPoint(x: 16, y: 33000),
      LineChartDataPoint(x: 17, y: 32000),
      LineChartDataPoint(x: 18, y: 34500),
      LineChartDataPoint(x: 19, y: 36000),
      LineChartDataPoint(x: 20, y: 35000),
      LineChartDataPoint(x: 21, y: 37500),
      LineChartDataPoint(x: 22, y: 39000),
      LineChartDataPoint(x: 23, y: 38000),
      LineChartDataPoint(x: 24, y: 40500),
      LineChartDataPoint(x: 25, y: 42000),
      LineChartDataPoint(x: 26, y: 41000),
      LineChartDataPoint(x: 27, y: 43500),
      LineChartDataPoint(x: 28, y: 45000),
      LineChartDataPoint(x: 29, y: 44000),
    ];
  }

  /// Get financial health score and factors
  static Map<String, dynamic> getFinancialHealth() {
    return {
      'score': 78, // Overall health score (0-100)
      'factors': {
        'savingsRate': 85, // Percentage of income saved
        'debtToIncome': 65, // Lower is better, inverted for display
        'budgetAdherence': 72, // How well user sticks to budget
        'emergencyFund': 80, // Emergency fund adequacy
      },
    };
  }

  /// Get trend data for metric sparklines (7 days)
  static Map<String, List<double>> getMetricTrendData() {
    return {
      'profitMargin': [55, 57, 56, 58, 59, 60, 60],
      'salesGrowth': [20, 21, 22, 21, 23, 24, 24],
      'earningRates': [18, 17, 16.5, 16, 16.2, 16, 16],
      'totalRevenue': [110, 115, 118, 120, 122, 124, 125],
    };
  }

  /// Generate random color
  static Color getRandomColor() {
    return AppColors.chartColors[_random.nextInt(AppColors.chartColors.length)];
  }

  /// Get spending categories for insights
  static List<Map<String, dynamic>> getSpendingCategories() {
    return [
      {
        'name': 'Shopping',
        'icon': Icons.shopping_bag_outlined,
        'amount': 1245.80,
        'percentage': 0.35,
        'color': AppColors.accentPink,
      },
      {
        'name': 'Food & Dining',
        'icon': Icons.restaurant_outlined,
        'amount': 892.50,
        'percentage': 0.25,
        'color': AppColors.accentYellow,
      },
      {
        'name': 'Transport',
        'icon': Icons.directions_car_outlined,
        'amount': 534.20,
        'percentage': 0.15,
        'color': AppColors.accentBlue,
      },
      {
        'name': 'Entertainment',
        'icon': Icons.movie_outlined,
        'amount': 445.60,
        'percentage': 0.125,
        'color': AppColors.accentPurple,
      },
      {
        'name': 'Others',
        'icon': Icons.more_horiz,
        'amount': 445.60,
        'percentage': 0.125,
        'color': AppColors.accentGreen,
      },
    ];
  }

  /// Get financial goals
  static List<Map<String, dynamic>> getFinancialGoals() {
    final now = DateTime.now();
    return [
      {
        'name': 'Emergency Fund',
        'icon': Icons.shield_outlined,
        'currentAmount': 8500.0,
        'targetAmount': 15000.0,
        'color': AppColors.accentGreen,
        'deadline': now.add(const Duration(days: 180)),
      },
      {
        'name': 'Vacation to Japan',
        'icon': Icons.flight_outlined,
        'currentAmount': 3200.0,
        'targetAmount': 5000.0,
        'color': AppColors.accentPink,
        'deadline': now.add(const Duration(days: 120)),
      },
      {
        'name': 'New Laptop',
        'icon': Icons.laptop_mac_outlined,
        'currentAmount': 1800.0,
        'targetAmount': 2500.0,
        'color': AppColors.accentBlue,
        'deadline': now.add(const Duration(days: 60)),
      },
    ];
  }

  /// Get activity feed items
  static List<Map<String, dynamic>> getActivityFeed() {
    final now = DateTime.now();
    return [
      {
        'title': 'Payment Received',
        'description': 'Salary payment of \$5,200 has been credited',
        'timestamp': now.subtract(const Duration(hours: 2)),
        'type': 'transaction',
        'icon': Icons.arrow_downward,
        'color': AppColors.accentGreen,
      },
      {
        'title': 'Goal Achievement',
        'description': 'You\'ve reached 70% of your Emergency Fund goal!',
        'timestamp': now.subtract(const Duration(hours: 5)),
        'type': 'achievement',
        'icon': Icons.emoji_events_outlined,
        'color': AppColors.accentYellow,
      },
      {
        'title': 'Budget Alert',
        'description': 'You\'ve spent 85% of your shopping budget',
        'timestamp': now.subtract(const Duration(days: 1)),
        'type': 'alert',
        'icon': Icons.warning_outlined,
        'color': AppColors.warning,
      },
      {
        'title': 'Bill Reminder',
        'description': 'Netflix subscription due in 3 days',
        'timestamp': now.subtract(const Duration(days: 1, hours: 5)),
        'type': 'reminder',
        'icon': Icons.notifications_outlined,
        'color': AppColors.accentPurple,
      },
      {
        'title': 'Large Transaction',
        'description': 'Grocery shopping of \$156.80 detected',
        'timestamp': now.subtract(const Duration(days: 2)),
        'type': 'transaction',
        'icon': Icons.receipt_long_outlined,
        'color': AppColors.accentBlue,
      },
    ];
  }

  /// Get credit score data
  static Map<String, dynamic> getCreditScore() {
    return {
      'score': 750,
      'rating': 'Excellent',
      'change': 15, // Points changed from last month
    };
  }

  /// Get investment portfolio data
  static Map<String, dynamic> getInvestmentPortfolio() {
    return {
      'totalValue': 45680.50,
      'todayChange': 1234.75,
      'todayChangePercent': 2.78,
      'investments': [
        {
          'symbol': 'AAPL',
          'name': 'Apple Inc.',
          'shares': 25.0,
          'value': 18750.00,
          'changePercent': 3.2,
        },
        {
          'symbol': 'GOOGL',
          'name': 'Alphabet Inc.',
          'shares': 15.0,
          'value': 12450.50,
          'changePercent': 1.8,
        },
        {
          'symbol': 'MSFT',
          'name': 'Microsoft Corp.',
          'shares': 20.0,
          'value': 14480.00,
          'changePercent': 2.5,
        },
      ],
    };
  }

  /// Get upcoming bills
  static Map<String, dynamic> getUpcomingBills() {
    final now = DateTime.now();
    return {
      'totalDue': 485.47,
      'bills': [
        {
          'name': 'Netflix Subscription',
          'amount': 15.99,
          'dueDate': now.add(const Duration(days: 2)),
          'icon': Icons.movie_outlined,
          'color': AppColors.error,
          'isRecurring': true,
        },
        {
          'name': 'Electricity Bill',
          'amount': 145.80,
          'dueDate': now.add(const Duration(days: 5)),
          'icon': Icons.bolt_outlined,
          'color': AppColors.accentYellow,
          'isRecurring': true,
        },
        {
          'name': 'Internet Service',
          'amount': 89.99,
          'dueDate': now.add(const Duration(days: 7)),
          'icon': Icons.wifi,
          'color': AppColors.accentBlue,
          'isRecurring': true,
        },
        {
          'name': 'Gym Membership',
          'amount': 49.99,
          'dueDate': now.add(const Duration(days: 10)),
          'icon': Icons.fitness_center,
          'color': AppColors.accentGreen,
          'isRecurring': true,
        },
        {
          'name': 'Phone Bill',
          'amount': 183.70,
          'dueDate': now.add(const Duration(days: 12)),
          'icon': Icons.phone_android,
          'color': AppColors.accentPurple,
          'isRecurring': true,
        },
      ],
    };
  }

  /// Get featured offers for carousel
  static List<Map<String, dynamic>> getFeaturedOffers() {
    return [
      {
        'title': 'Premium Credit Card',
        'description': 'Get 5% cashback on all purchases. Limited time offer!',
        'icon': Icons.credit_card,
        'actionText': 'Apply Now',
      },
      {
        'title': 'Investment Opportunity',
        'description':
            'Start investing with as low as \$100. Grow your wealth today.',
        'icon': Icons.trending_up,
        'actionText': 'Learn More',
      },
      {
        'title': 'Save on Bills',
        'description': 'Set up auto-pay and save 10% on your monthly bills.',
        'icon': Icons.savings_outlined,
        'actionText': 'Enable Auto-Pay',
      },
      {
        'title': 'Financial Tip',
        'description':
            'Track your spending to reach your savings goals faster.',
        'icon': Icons.lightbulb_outline,
        'actionText': 'View Tips',
      },
      {
        'title': 'Cashback Rewards',
        'description': 'Earn up to \$500 cashback on your next purchase.',
        'icon': Icons.card_giftcard,
        'actionText': 'Claim Reward',
      },
    ];
  }

  /// Get multiple credit cards for carousel
  static List<Map<String, dynamic>> getMultipleCreditCards() {
    return [
      {
        'cardNumber': '4532123456789012',
        'cardHolder': 'MARK JOHNSON',
        'expiryDate': '12/25',
        'balance': 12450.00,
        'cardType': 'Visa',
      },
      {
        'cardNumber': '5425233430109903',
        'cardHolder': 'MARK JOHNSON',
        'expiryDate': '08/26',
        'balance': 8320.50,
        'cardType': 'Mastercard',
      },
      {
        'cardNumber': '378282246310005',
        'cardHolder': 'MARK JOHNSON',
        'expiryDate': '03/27',
        'balance': 15680.75,
        'cardType': 'Amex',
      },
      {
        'cardNumber': '6011111111111117',
        'cardHolder': 'MARK JOHNSON',
        'expiryDate': '11/25',
        'balance': 5240.20,
        'cardType': 'Discover',
      },
    ];
  }

  /// Get personalized insights for carousel
  static List<Map<String, dynamic>> getPersonalizedInsights() {
    return [
      {
        'title': 'Great Savings!',
        'description': 'You saved 15% more this month compared to last month.',
        'icon': Icons.emoji_events_outlined,
        'type': 'success',
        'color': AppColors.accentGreen,
      },
      {
        'title': 'Coffee Spending Alert',
        'description':
            'Your coffee spending is up 20%. Consider brewing at home.',
        'icon': Icons.warning_outlined,
        'type': 'warning',
        'color': AppColors.warning,
      },
      {
        'title': 'Investment Tip',
        'description':
            'You have \$2,500 surplus. Consider investing for better returns.',
        'icon': Icons.lightbulb_outline,
        'type': 'tip',
        'color': AppColors.accentYellow,
      },
      {
        'title': 'Budget Update',
        'description': 'You\'re on track to meet your monthly budget goals.',
        'icon': Icons.check_circle_outline,
        'type': 'success',
        'color': AppColors.accentGreen,
      },
      {
        'title': 'Subscription Review',
        'description': 'You have 5 active subscriptions totaling \$89/month.',
        'icon': Icons.info_outline,
        'type': 'info',
        'color': AppColors.accentBlue,
      },
    ];
  }
}
