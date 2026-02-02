import 'package:flutter/material.dart';

class QuickInvokeHeader extends StatelessWidget {
  const QuickInvokeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, left: 8, right: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(" Quick Invoke", style: TextStyle(fontSize: 18)),
          Container(
            decoration: ShapeDecoration(
              color: Color(0xffFAFAFA),

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.add, color: Colors.blue),
            ),
          ),
        ],
      ),
    );
  }
}
