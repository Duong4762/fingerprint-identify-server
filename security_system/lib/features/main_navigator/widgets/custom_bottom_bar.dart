import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:security_system/features/main_navigator/bottom_nav_bar_model.dart';
import 'package:security_system/features/main_navigator/home_bottom_bar_type.dart';
import 'package:security_system/generated/assets.gen.dart';


class CustomBottomNavigationBar extends StatelessWidget {
  final BottomNavBarType type;
  final Function(BottomNavBarType) onTap;

  const CustomBottomNavigationBar({
    super.key,
    required this.type,
    required this.onTap,
  });

  int _getActiveIndex() {
    switch (type) {
      case BottomNavBarType.home:
        return 0;
      case BottomNavBarType.history:
        return 1;
      case BottomNavBarType.attandance:
        return 2;
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<BottomNavBar> bottomNavItems = [
      BottomNavBar(
        label: "Trang chủ",
        icon: (Color color) => Assets.svg.icHome.svg(
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            height: 24),
      ),
      BottomNavBar(
        label: "Lịch sử",
        icon: (Color color) => Assets.svg.icHeart.svg(
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            height: 24),
      ),
      BottomNavBar(
        label: "Bảng công",
        icon: (Color color) => Assets.svg.icClock.svg(
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            height: 24),
      ),
    ];

    return AnimatedBottomNavigationBar.builder(
      itemCount: bottomNavItems.length,
      tabBuilder: (int index, bool isActive) {
        final color = isActive ? Colors.green : Colors.black;
        return Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            bottomNavItems[index].icon(color),
            Text(
              bottomNavItems[index].label,
              style: TextStyle(
                fontSize: 10,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        );
      },
      activeIndex: _getActiveIndex(),
      gapLocation: GapLocation.none,
      leftCornerRadius: 0,
      rightCornerRadius: 0,
      backgroundColor: Colors.white,
      splashColor: Colors.transparent,
      splashRadius: 0,
      elevation: 0,
      onTap: (index) {
        final BottomNavBarType selectedType = BottomNavBarType.values[index];
        onTap(selectedType);
      },
      borderColor: Colors.grey.shade100,
      borderWidth: 2,
    );
  }
}
