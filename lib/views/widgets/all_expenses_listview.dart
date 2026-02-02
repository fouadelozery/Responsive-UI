import 'package:flutter/material.dart';
import 'package:responsive_ui/utilles/app_images.dart';
import 'package:responsive_ui/views/widgets/all_expenses_item.dart';
import 'package:responsive_ui/models/all_expenses_model.dart';

class AllExpensesListview extends StatefulWidget {
  const AllExpensesListview({super.key});

  @override
  State<AllExpensesListview> createState() => _AllExpensesListviewState();
}

class _AllExpensesListviewState extends State<AllExpensesListview> {
  final List<AllExpensesModel> items = [
    AllExpensesModel(
      title: "Balance",
      data: "Aug 20, 2023",
      image: Assets.imagesMoneys,
    ),
    AllExpensesModel(
      title: "Income",
      data: "Aug 20, 2023",
      image: Assets.imagesCardSend,
    ),
    AllExpensesModel(
      title: "Expenses",
      data: "Aug 20, 2023",
      image: Assets.imagesCardReceive,
    ),
  ];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = 0;
              });
            },
            child: AllExpensesItem(
              allExpensesModel: items[0],
              isSelected: selectedIndex == 0,
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = 1;
              });
            },
            child: AllExpensesItem(
              allExpensesModel: items[1],
              isSelected: selectedIndex == 1,
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = 2;
              });
            },
            child: AllExpensesItem(
              allExpensesModel: items[2],
              isSelected: selectedIndex == 2,
            ),
          ),
        ),
      ],
    );
  }
}
