import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/my_card_section.dart';
import 'package:responsive_ui/views/widgets/my_transaction_history.dart';

class MycardAndTransactionSection extends StatelessWidget {
  const MycardAndTransactionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MyCardSection(),
        Divider(
          thickness: 1,
          color: Colors.grey[300],
          endIndent: 16,
          indent: 16,
          height: 24,
        ),
        MyTransactionHistory(),
      ],
    );
  }
}
