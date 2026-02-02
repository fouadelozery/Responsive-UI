import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/all_expenss_and_quick.dart';
import 'package:responsive_ui/views/widgets/custom_drawer.dart';
import 'package:responsive_ui/views/widgets/mycard_and_transaction_and_income.dart';

class DeskDashboard extends StatelessWidget {
  const DeskDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(flex: 2, child: CustomDrawer()),
          SizedBox(width: 32),
          Expanded(
            flex: 9,
            child: CustomScrollView(
              slivers: [
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Row(
                    children: [
                      Expanded(flex: 6, child: ALLExpenesAndQuick()),
                      SizedBox(width: 32),
                      Expanded(flex: 3, child: MycardAndTransactionAndIncome()),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
