import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/in_come.dart';
import 'package:responsive_ui/views/widgets/mycard_and_transaction_section.dart';

class MycardAndTransactionAndIncome extends StatelessWidget {
  const MycardAndTransactionAndIncome({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MycardAndTransactionSection(),
        SizedBox(height: 12),
        Expanded(child: InCome()),
      ],
    );
  }
}
