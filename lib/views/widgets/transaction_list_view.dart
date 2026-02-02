import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/transaction_item.dart';
import 'package:responsive_ui/models/transaction_model.dart';

class TransactionListView extends StatelessWidget {
  const TransactionListView({super.key});
  static const items = [
    TransactionModel(
      title: 'Grocery',
      subtitle: 'Walmart',
      amount: '\$50.00',
      isExpense: true,
    ),
    TransactionModel(
      title: 'Salary',
      subtitle: 'Company Inc.',
      amount: '\$150  0.00',
      isExpense: false,
    ),
    TransactionModel(
      title: 'Electricity Bill',
      subtitle: 'Utility',
      amount: '\$75.00',
      isExpense: true,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...items.map((e) => TransactionItem(transactionModel: e)).toList(),
      ],
    );
  }
}
