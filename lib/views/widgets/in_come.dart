import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/icome_section_body.dart';

class InCome extends StatelessWidget {
  const InCome({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Text(
                "InCome",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(width: 1, color: Colors.grey.shade300),
                  ),
                ),
                child: Row(
                  children: [
                    const Text(
                      "Monthly",
                      style: TextStyle(fontSize: 14, color: Color(0xff064061)),
                    ),
                    const SizedBox(width: 12),
                    Transform.rotate(
                      angle: -1.58,
                      child: const Icon(
                        Icons.arrow_back_ios_new_outlined,
                        color: Color(0xff064061),
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          IncomeSectionBody(),
        ],
      ),
    );
  }
}
