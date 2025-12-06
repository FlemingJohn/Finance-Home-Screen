import 'package:flutter/material.dart';
import '../../models/transaction.dart';
import 'transaction_item.dart';

/// Transaction list widget
class TransactionList extends StatelessWidget {
  final List<Transaction> transactions;
  final int? maxItems;
  final ScrollPhysics? physics;

  const TransactionList({
    super.key,
    required this.transactions,
    this.maxItems,
    this.physics,
  });

  @override
  Widget build(BuildContext context) {
    final displayTransactions = maxItems != null
        ? transactions.take(maxItems!).toList()
        : transactions;

    if (displayTransactions.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: Text('No transactions yet'),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: physics ?? const NeverScrollableScrollPhysics(),
      itemCount: displayTransactions.length,
      itemBuilder: (context, index) {
        return TransactionItem(transaction: displayTransactions[index]);
      },
    );
  }
}
