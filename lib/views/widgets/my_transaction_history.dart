import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/transaction_list_view.dart';

class MyTransactionHistory extends StatelessWidget {
  const MyTransactionHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Transaction History',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                'See All',
                style: TextStyle(fontSize: 18, color: Colors.blue),
              ),
            ],
          ),
          TransactionListView(),
        ],
      ),
    );
  }
}
