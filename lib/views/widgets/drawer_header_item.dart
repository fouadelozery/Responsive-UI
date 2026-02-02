import 'package:flutter/material.dart';
import 'package:responsive_ui/utilles/app_images.dart';
import 'package:svg_flutter/svg.dart';

class DrawerHeaderItem extends StatelessWidget {
  const DrawerHeaderItem({super.key});

  @override
  Widget build(BuildContext context) {
    return DrawerHeader(
      child: Column(
        children: [
          Container(
            height: 50,
            width: 120,
            color: const Color(0xffC4C4C4),
            child: FittedBox(
              child: SvgPicture.asset(
                Assets.imagesGallery,
                width: 25,
                height: 25,
              ),
            ),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: Container(
              height: 80,
              width: 220,
              decoration: BoxDecoration(
                color: const Color(0xffFAFAFA),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  FittedBox(
                    child: SvgPicture.asset(
                      "assests/images/Frame.svg",
                      width: 32,
                      height: 32,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Lekan Okeowo",
                          style: TextStyle(
                            fontSize: 16,
                            color: const Color(0xff064061),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "demo@gmail.com",
                          style: TextStyle(
                            fontSize: 14,
                            color: const Color(0xffAAAAAA),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
