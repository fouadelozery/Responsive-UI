import 'package:flutter/material.dart';

class AdaptiveLayout extends StatelessWidget {
  const AdaptiveLayout({
    super.key,
    required this.mobileLayout,
    required this.tabLayout,
    required this.deskLayout,
  });
  final WidgetBuilder mobileLayout, tabLayout, deskLayout;
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constrains) {
        if (constrains.maxWidth < 700) {
          return mobileLayout(context);
        } else if (constrains.maxHeight > 700 && constrains.maxWidth < 1300) {
          return tabLayout(context);
        } else {
          return deskLayout(context);
        }
      },
    );
  }
}
