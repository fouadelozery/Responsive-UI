import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/custom_drawer.dart';
import 'package:responsive_ui/views/widgets/mobile_dashboard.dart';

class TabletDashboard extends StatelessWidget {
  const TabletDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start, // لضمان محاذاة العناصر من الأعلى
        children: [
          // الدروير الجانبي ثابت بنسبة 1
          const Expanded(flex: 1, child: CustomDrawer()),

          const SizedBox(width: 32),

          // محتوى الداشبورد بنسبة 3 مع إضافة خاصية التمرير
          Expanded(
            flex: 3,
            child: SingleChildScrollView(
              // الحل الجذري لمشكلة الـ Overflow
              child: Column(
                children: const [
                  SizedBox(height: 40), // مسافة جمالية علوية
                  MobileDashboard(),
                  SizedBox(height: 40), // مسافة جمالية سفلية
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
