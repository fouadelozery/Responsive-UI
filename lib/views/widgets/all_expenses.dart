import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/all_expenses_header.dart';
import 'package:responsive_ui/views/widgets/all_expenses_listview.dart';

class AllExpenses extends StatelessWidget {
  const AllExpenses({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  AllExpensesHeader(),
                  SizedBox(height: 12),
                  IntrinsicHeight(child: AllExpensesListview()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
