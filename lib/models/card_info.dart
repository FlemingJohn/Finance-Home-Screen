import 'package:flutter/material.dart';

/// Card information model
class CardInfo {
  final String id;
  final String cardNumber;
  final String cardHolder;
  final String expiryDate;
  final String cvv;
  final CardType cardType;
  final double balance;
  final Color cardColor;

  CardInfo({
    required this.id,
    required this.cardNumber,
    required this.cardHolder,
    required this.expiryDate,
    required this.cvv,
    required this.cardType,
    required this.balance,
    required this.cardColor,
  });

  /// Get masked card number (e.g., **** **** **** 1234)
  String get maskedCardNumber {
    if (cardNumber.length < 4) return cardNumber;
    final lastFour = cardNumber.substring(cardNumber.length - 4);
    return '**** **** **** $lastFour';
  }

  /// Get formatted card number (e.g., 1234 5678 9012 3456)
  String get formattedCardNumber {
    if (cardNumber.length != 16) return cardNumber;
    return '${cardNumber.substring(0, 4)} ${cardNumber.substring(4, 8)} ${cardNumber.substring(8, 12)} ${cardNumber.substring(12, 16)}';
  }

  /// Create a copy with modified fields
  CardInfo copyWith({
    String? id,
    String? cardNumber,
    String? cardHolder,
    String? expiryDate,
    String? cvv,
    CardType? cardType,
    double? balance,
    Color? cardColor,
  }) {
    return CardInfo(
      id: id ?? this.id,
      cardNumber: cardNumber ?? this.cardNumber,
      cardHolder: cardHolder ?? this.cardHolder,
      expiryDate: expiryDate ?? this.expiryDate,
      cvv: cvv ?? this.cvv,
      cardType: cardType ?? this.cardType,
      balance: balance ?? this.balance,
      cardColor: cardColor ?? this.cardColor,
    );
  }
}

/// Card type enum
enum CardType { visa, mastercard, amex, discover }

extension CardTypeExtension on CardType {
  String get name {
    switch (this) {
      case CardType.visa:
        return 'VISA';
      case CardType.mastercard:
        return 'Mastercard';
      case CardType.amex:
        return 'American Express';
      case CardType.discover:
        return 'Discover';
    }
  }
}
