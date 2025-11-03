import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:security_system/features/main_navigator/widgets/custom_bottom_bar.dart';
import 'package:security_system/router.dart';

import 'home_bottom_bar_type.dart';

class MainNavigatorPage extends StatelessWidget {
  final Widget child;

  const MainNavigatorPage({super.key, required this.child});

  BottomNavBarType _getCurrentTab(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();

    if (location.startsWith(AppRoute.history.getPath)) {
      return BottomNavBarType.history;
    } else if (location.startsWith(AppRoute.attandance.getPath)) {
      return BottomNavBarType.attandance;
    }
    return BottomNavBarType.home;
  }

  void _onBottomNavBarTap(BuildContext context, BottomNavBarType type) {
    final currentTab = _getCurrentTab(context);

    if (currentTab == type) return;

    switch (type) {
      case BottomNavBarType.home:
        context.go(AppRoute.home.getPath);
        break;
      case BottomNavBarType.history:
        context.go(AppRoute.history.getPath);
        break;
      case BottomNavBarType.attandance:
        context.go(AppRoute.attandance.getPath);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentTab = _getCurrentTab(context);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        top: false,
        child: child,
      ),
      bottomNavigationBar: CustomBottomNavigationBar(
        type: currentTab,
        onTap: (BottomNavBarType type) => _onBottomNavBarTap(context, type),

      ),
    );
  }
}
