import 'package:flutter/material.dart';
import 'package:svg_flutter/svg_flutter.dart';

class AllExpensesItemHeader extends StatelessWidget {
  const AllExpensesItemHeader({
    super.key,
    required this.image,
    this.imageBackgroundColor,
    this.imageColor,
  });

  final String image;
  final Color? imageBackgroundColor, imageColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 60),
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  decoration: ShapeDecoration(
                    shape: const OvalBorder(),
                    color: imageBackgroundColor ?? const Color(0xffFAFAFA),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      image,
                      colorFilter: imageColor != null
                          ? ColorFilter.mode(imageColor!, BlendMode.srcIn)
                          : null,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Spacer(),

          /// 2. السهم (ثابت لا يحتاج لمرونة)
          Transform.rotate(
            angle: 3.14159, // لتدوير السهم ليصبح لليمين إذا كان التصميم RTL
            child: Icon(
              Icons.arrow_back_ios_new_outlined,
              size: 20, // حجم مناسب للتجاوب
              color: imageColor == null
                  ? const Color(0xff064061)
                  : Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
