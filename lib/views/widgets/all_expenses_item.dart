import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/in_active_and_active_all_expenses.dart';
import '../../models/all_expenses_model.dart';

class AllExpensesItem extends StatelessWidget {
  const AllExpensesItem({
    super.key,
    required this.allExpensesModel,
    required this.isSelected,
  });

  final AllExpensesModel allExpensesModel;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      transitionBuilder: (child, animation) {
        return ScaleTransition(
          scale: animation,
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      child: isSelected
          ? ActiveAllExpenses(allExpensesModel: allExpensesModel)
          : InActiveAllExpenses(allExpensesModel: allExpensesModel),
    );
  }
}
