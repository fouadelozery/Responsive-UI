import 'package:flutter/material.dart';

class CustomDot extends StatelessWidget {
  const CustomDot({super.key, required this.isAcive});
  final bool isAcive;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      child: Container(
        width: isAcive ? 18 : 10,
        height: 10,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isAcive ? Colors.blue : Colors.grey,
        ),
      ),
    );
  }
}
