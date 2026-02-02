import 'package:flutter/material.dart';
import 'package:responsive_ui/models/transaction_model.dart';

class TransactionItem extends StatelessWidget {
  const TransactionItem({super.key, required this.transactionModel});
  final TransactionModel transactionModel;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.grey[100],
      child: SizedBox(
        height: 60,
        child: ListTile(
          title: Text(transactionModel.title),
          subtitle: Text(transactionModel.subtitle),
          trailing: SizedBox(
            height: 30,
            child: Text(
              transactionModel.amount,
              style: TextStyle(
                color: transactionModel.isExpense ? Colors.red : Colors.green,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
