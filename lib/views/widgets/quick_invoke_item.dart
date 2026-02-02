import 'package:flutter/material.dart';
import 'package:svg_flutter/svg.dart';
import 'package:responsive_ui/models/quick_invoke_model.dart';

class QuickInvokeItem extends StatelessWidget {
  const QuickInvokeItem({super.key, required this.quickInvokeModel});

  final QuickInvokeModel quickInvokeModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          SvgPicture.asset(quickInvokeModel.image, width: 40, height: 40),

          const SizedBox(width: 12),

          /// ❌ لا Flexible
          /// ✅ النص يتحكم في نفسه
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                quickInvokeModel.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff064061),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                quickInvokeModel.subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14, color: Color(0xff9B9B9B)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
