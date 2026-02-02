import 'package:flutter/material.dart';
import 'package:responsive_ui/utilles/size_configure.dart';
import 'package:responsive_ui/views/adaptive_layout.dart';
import 'package:responsive_ui/views/widgets/custom_drawer.dart';
import 'package:responsive_ui/views/widgets/desk_dashboard.dart';
import 'package:responsive_ui/views/widgets/mobile_dashboard.dart';
import 'package:responsive_ui/views/widgets/tablet_dashboard.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  final GlobalKey<ScaffoldState> globalKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: globalKey,
      backgroundColor: Color(0xfff7f9fa),
      appBar: MediaQuery.sizeOf(context).width < SizeConfigure.tablet
          ? AppBar(
              leading: IconButton(
                onPressed: () {
                  globalKey.currentState!.openDrawer();
                },
                icon: Icon(Icons.menu),
              ),
            )
          : null,
      drawer: MediaQuery.sizeOf(context).width < SizeConfigure.tablet
          ? CustomDrawer()
          : null,
      body: AdaptiveLayout(
        mobileLayout: (BuildContext context) => MobileDashboard(),
        tabLayout: (BuildContext context) => TabletDashboard(),
        deskLayout: (BuildContext context) => DeskDashboard(),
      ),
    );
  }
}
