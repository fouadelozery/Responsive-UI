import 'package:flutter/material.dart';
import 'package:responsive_ui/models/item_detail_model.dart';

class ItemDetails extends StatelessWidget {
  const ItemDetails({super.key, required this.itemDetailModel});
  final ItemDetailModel itemDetailModel;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: double.infinity,
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        horizontalTitleGap: 10,
        leading: Container(
          height: 12,
          width: 12,
          decoration: ShapeDecoration(
            shape: const OvalBorder(),
            color: itemDetailModel.color,
          ),
        ),
        title: Text(
          itemDetailModel.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 14, color: Color(0xff064061)),
        ),
        trailing: Text(
          itemDetailModel.value,
          style: const TextStyle(color: Colors.blue, fontSize: 14),
        ),
      ),
    );
  }
}
