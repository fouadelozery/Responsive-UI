import 'package:flutter/material.dart';
import 'package:responsive_ui/models/item_detail_model.dart';
import 'package:responsive_ui/views/widgets/item_details.dart';

class IncomeDetails extends StatelessWidget {
  const IncomeDetails({super.key});

  static const item = [
    ItemDetailModel(title: "Design service", value: "40%", color: Colors.blue),
    ItemDetailModel(
      title: "Design product",
      value: "30%",
      color: Colors.lightBlue,
    ),
    ItemDetailModel(
      title: "Product Roytill",
      value: "20%",
      color: Color(0xff064061),
    ),
    ItemDetailModel(
      title: "Product  others",
      value: "25%",
      color: Color(0xffE2DECD),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [...item.map((e) => ItemDetails(itemDetailModel: e)).toList()],
    );
  }
}
