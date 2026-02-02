import 'package:flutter/material.dart';
import 'package:responsive_ui/utilles/app_images.dart';
import 'package:responsive_ui/views/widgets/drawer_header_item.dart';
import 'package:responsive_ui/views/widgets/drawer_list_view.dart';
import 'package:responsive_ui/models/drawer_model.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  int topSelectedIndex = 0;
  int bottomSelectedIndex = -1;

  final List<DrawerModel> items = const [
    DrawerModel(title: "Dashboard", image: "assests/images/category-2.svg"),
    DrawerModel(
      title: "My Transaction",
      image: "assests/images/convert-card.svg",
    ),
    DrawerModel(title: "Statistic", image: "assests/images/graph.svg"),
    DrawerModel(title: "Wallet", image: "assests/images/wallet-2.svg"),
    DrawerModel(title: "My Investment", image: Assets.imagesChart2),
  ];

  final List<DrawerModel> bottomItems = const [
    DrawerModel(title: "Setting System", image: Assets.imagesChart2),
    DrawerModel(title: "Logout", image: Assets.imagesLogout),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width * 0.7,
      color: Colors.white,
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: Align(
              alignment: Alignment.centerLeft,
              child: DrawerHeaderItem(),
            ),
          ),

          DrawerListView(
            items: items,
            selectedIndex: topSelectedIndex,
            onItemTap: (index) {
              setState(() {
                topSelectedIndex = index;
                bottomSelectedIndex = -1;
              });
            },
          ),

          /// THIS IS THE "EXPANDED SIZEDBOX"
          const SliverFillRemaining(hasScrollBody: false, child: SizedBox()),

          /// BOTTOM LIST
          DrawerListView(
            items: bottomItems,
            selectedIndex: bottomSelectedIndex,
            onItemTap: (index) {
              setState(() {
                bottomSelectedIndex = index;
                topSelectedIndex = -1;
              });
            },
          ),
          SliverToBoxAdapter(child: const SizedBox(height: 40)),
        ],
      ),
    );
  }
}
