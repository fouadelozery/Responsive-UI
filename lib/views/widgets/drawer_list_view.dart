import 'package:flutter/material.dart';
import 'package:responsive_ui/views/widgets/custom_drawer_item.dart';
import 'package:responsive_ui/models/drawer_model.dart';

class DrawerListView extends StatelessWidget {
  const DrawerListView({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onItemTap,
  });

  final List<DrawerModel> items;
  final int selectedIndex;
  final Function(int) onItemTap;

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 4),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: CustomDrawerItem(
            drawerModel: items[index],
            isActive: index == selectedIndex,
            onTap: () => onItemTap(index),
          ),
        );
      },
    );
  }
}

class DrawerListView2 extends StatelessWidget {
  const DrawerListView2({
    super.key,
    required this.item,
    required this.selectedIndex,
    required this.onItemTap,
  });

  final List<DrawerModel> item;
  final int selectedIndex;
  final Function(int) onItemTap;

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: item.length,
      separatorBuilder: (_, __) => const SizedBox(height: 4),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: CustomDrawerItem(
            drawerModel: item[index],
            isActive: index == selectedIndex,
            onTap: () => onItemTap(index),
          ),
        );
      },
    );
  }
}
