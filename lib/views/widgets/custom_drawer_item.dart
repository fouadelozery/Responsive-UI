import 'package:flutter/material.dart';
import 'package:responsive_ui/models/drawer_model.dart';
import 'package:responsive_ui/views/widgets/responsive_font_size.dart';
import 'package:svg_flutter/svg.dart';

class CustomDrawerItem extends StatelessWidget {
  const CustomDrawerItem({
    super.key,
    required this.drawerModel,
    required this.isActive,
    required this.onTap,
  });

  final DrawerModel drawerModel;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            SizedBox(
              height: 24,
              width: 24,
              child: SvgPicture.asset(
                drawerModel.image,
                colorFilter: ColorFilter.mode(
                  isActive ? const Color(0xff4EB7F2) : const Color(0xff064061),
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Text(
                drawerModel.title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isActive
                      ? const Color(0xff4EB7F2)
                      : const Color(0xff064061),
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                  fontSize: getResponsiveFontSize(context, fontSize: 16),
                ),
              ),
            ),
            if (isActive)
              Container(
                width: 3.27,
                height: 18,
                color: const Color(0xff4EB7F2),
              ),
          ],
        ),
      ),
    );
  }
}
