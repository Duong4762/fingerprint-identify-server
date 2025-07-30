import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:veconnect/core/utils/theme_utils.dart';
import 'package:veconnect/feature/home/home_bottom_bar_type.dart';
import 'package:veconnect/gen/app_size.dart';
import 'package:veconnect/generated/assets.gen.dart';
import 'package:veconnect/feature/home/bottom_nav_bar_model.dart';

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
      case BottomNavBarType.location:
        return 0;
      case BottomNavBarType.journey:
        return 1;
      case BottomNavBarType.health:
        return 2;
      case BottomNavBarType.notification:
        return 3;
      case BottomNavBarType.menu:
        return 4;
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<BottomNavBar> bottomNavItems = [
      BottomNavBar(
        label: "Định vị",
        icon: (Color color) => Assets.svg.icLocation.svg(
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            height: AppSize.size24),
      ),
      BottomNavBar(
        label: "lịch trình",
        icon: (Color color) => Assets.svg.icLocation.svg(
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            height: AppSize.size24),
      ),
      BottomNavBar(
        label: "Sức khỏe",
        icon: (Color color) => Assets.svg.icHeart.svg(
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            height: AppSize.size24),
      ),
      BottomNavBar(
        label: "Thông báo",
        icon: (Color color) => Assets.svg.icNotification.svg(
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            height: AppSize.size24),
      ),
      BottomNavBar(
        label: "Menu",
        icon: (Color color) => Assets.svg.icMenu.svg(
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            height: AppSize.size24),
      ),
    ];

    return AnimatedBottomNavigationBar.builder(
      itemCount: bottomNavItems.length,
      tabBuilder: (int index, bool isActive) {
        final color = isActive ? Colors.red : Colors.black;
        return isActive
            ? Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  bottomNavItems[index].icon(color),
                  Text(
                    bottomNavItems[index].label,
                    style: TextStyle(
                      fontSize: AppSize.size12,
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )
            : Transform.scale(
                scale: 0.5,
                child: bottomNavItems[index].icon(color),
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
      shadow: const BoxShadow(
        color: Color.fromRGBO(0, 0, 0, 0.1),
        blurRadius: 40,
        spreadRadius: 0,
        offset: Offset(0, -5),
      ),
    );
  }
}
