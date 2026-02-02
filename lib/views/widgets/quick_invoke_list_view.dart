import 'package:flutter/material.dart';
import 'package:responsive_ui/utilles/app_images.dart';
import 'package:responsive_ui/views/widgets/quick_invoke_item.dart';
import 'package:responsive_ui/models/quick_invoke_model.dart';

class QuickInvokeListView extends StatelessWidget {
  const QuickInvokeListView({super.key});
  static List<QuickInvokeModel> items = [
    QuickInvokeModel(
      title: 'Madrani Andi',
      subtitle: 'Madraniadi20@gmail',
      image: Assets.imagesAvater1,
    ),
    QuickInvokeModel(
      title: 'Josua Nunito',
      subtitle: 'Josh Nunito@gmail.com',
      image: Assets.imagesAvater2,
    ),
    QuickInvokeModel(
      title: 'Madrani Andi',
      subtitle: 'Madraniadi20@gmail',
      image: Assets.imagesAvater1,
    ),
    QuickInvokeModel(
      title: 'Josua Nunito',
      subtitle: 'Josh Nunito@gmail.com',
      image: Assets.imagesAvater2,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,

        padding: const EdgeInsets.symmetric(horizontal: 10),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IntrinsicWidth(
              child: QuickInvokeItem(quickInvokeModel: items[index]),
            ),
          );
        },
      ),
    );
  }
}
