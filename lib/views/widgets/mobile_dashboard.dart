import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/all_expenss_and_quick.dart';
import 'package:responsive_ui/views/widgets/in_come.dart';
import 'package:responsive_ui/views/widgets/mycard_and_transaction_section.dart';

class MobileDashboard extends StatelessWidget {
  const MobileDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: const [
            ALLExpenesAndQuick(),
            SizedBox(height: 12),
            MycardAndTransactionSection(),
            SizedBox(height: 12),
            InCome(),
            SizedBox(height: 28),
          ],
        ),
      ),
    );
  }
}
