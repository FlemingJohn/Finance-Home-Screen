import 'package:intl/intl.dart';

/// Service for formatting numbers, dates, and other data
class FormatService {
  /// Format amount as currency
  static String formatCurrency(double amount, {String symbol = '\$'}) {
    final formatter = NumberFormat('#,##0.00', 'en_US');
    return '$symbol${formatter.format(amount.abs())}';
  }

  /// Format amount with sign
  static String formatCurrencyWithSign(double amount, {String symbol = '\$'}) {
    final formatted = formatCurrency(amount, symbol: symbol);
    return amount >= 0 ? '+$formatted' : '-$formatted';
  }

  /// Format compact currency (e.g., $1.2K, $3.5M)
  static String formatCompactCurrency(double amount, {String symbol = '\$'}) {
    if (amount.abs() >= 1000000) {
      return '$symbol${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount.abs() >= 1000) {
      return '$symbol${(amount / 1000).toStringAsFixed(1)}K';
    } else {
      return formatCurrency(amount, symbol: symbol);
    }
  }

  /// Format percentage
  static String formatPercentage(double value, {int decimals = 1}) {
    return '${value.toStringAsFixed(decimals)}%';
  }

  /// Format date
  static String formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final dateToCheck = DateTime(date.year, date.month, date.day);

    if (dateToCheck == today) {
      return 'Today';
    } else if (dateToCheck == yesterday) {
      return 'Yesterday';
    } else if (now.difference(date).inDays < 7) {
      return DateFormat('EEEE').format(date);
    } else {
      return DateFormat('MMM d, yyyy').format(date);
    }
  }

  /// Format time
  static String formatTime(DateTime date) {
    return DateFormat('h:mm a').format(date);
  }

  /// Format date and time
  static String formatDateTime(DateTime date) {
    return '${formatDate(date)} at ${formatTime(date)}';
  }

  /// Format card number (masked)
  static String formatCardNumber(String number) {
    if (number.length < 4) return number;
    final lastFour = number.substring(number.length - 4);
    return '**** **** **** $lastFour';
  }

  /// Format account number
  static String formatAccountNumber(String number) {
    if (number.length < 4) return number;
    final lastFour = number.substring(number.length - 4);
    return '****$lastFour';
  }

  /// Format large numbers with K, M, B suffixes
  static String formatLargeNumber(double number) {
    if (number.abs() >= 1000000000) {
      return '${(number / 1000000000).toStringAsFixed(1)}B';
    } else if (number.abs() >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number.abs() >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    } else {
      return number.toStringAsFixed(0);
    }
  }
}
