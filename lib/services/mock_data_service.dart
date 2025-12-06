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
      name: 'Mark Johnson',
      email: 'mark.johnson@example.com',
      profileImage: 'MJ',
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

  /// Generate random color
  static Color getRandomColor() {
    return AppColors.chartColors[_random.nextInt(AppColors.chartColors.length)];
  }
}
