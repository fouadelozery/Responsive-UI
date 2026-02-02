import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/custom_dot.dart';

class DotsIndicator extends StatelessWidget {
  const DotsIndicator({super.key, required this.currentPageIndex});
  final int currentPageIndex;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List.generate(
          3,
          (index) => Padding(
            padding: const EdgeInsets.only(left: 10),
            child: CustomDot(isAcive: index == currentPageIndex),
          ),
        ),
      ],
    );
  }
}
