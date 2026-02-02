import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/all_expenses.dart';
import 'package:responsive_ui/views/widgets/quick_invoke.dart';

class ALLExpenesAndQuick extends StatelessWidget {
  const ALLExpenesAndQuick({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [AllExpenses(), SizedBox(height: 16), QuickInvoke()],
        ),
      ),
    );
  }
}
