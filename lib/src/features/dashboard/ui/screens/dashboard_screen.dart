import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:utils_material/utils_material.dart';

import '../../../../core/di/injection_container.dart';
import '../models/content_view.dart';
import '../widgets/custom_navigation_bar_item.dart';
import '../../../badge/presentation/screens/badge_screen.dart';
import '../../../badge_exchange_history/presentation/screens/exchange_history_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: serviceLocator.allReady(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        } else {
          return Scaffold(
            appBar: const _AppBar(),
            body: _DashboardBody(),
          );
        }
      },
    );
  }
}

class _DashboardBody extends StatelessWidget {
  _DashboardBody();

  final contents = [
    ContentView(
      content: const BadgeScreen(),
      tab: CustomNavigationBarItem(Icons.price_change, 'Cambio de divisa'),
    ),
    ContentView(
      content: const ExchangeHistoryScreen(),
      tab: CustomNavigationBarItem(Icons.history, 'Historial'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      tabBuilder: (_, index) => contents[index].content,
      tabBar: CupertinoTabBar(items: contents.map((e) => e.tab).toList()),
    );
  }
}

class _AppBar extends StatelessWidget implements PreferredSizeWidget {
  const _AppBar();

  @override
  Widget build(BuildContext context) {
    return PlaneAppBar(
      title: const Text(
        "APP DIVISA",
        style: TextStyle(
          fontSize: 30,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size(double.infinity, kToolbarHeight + 12);
}
