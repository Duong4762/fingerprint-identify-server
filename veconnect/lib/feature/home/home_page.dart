import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:veconnect/feature/home/home_bottom_bar_type.dart';
import 'package:veconnect/router.dart';
import 'package:veconnect/feature/home/custom_bottom_bar.dart';

class HomePage extends StatefulWidget {
  final Widget child;

  const HomePage({super.key, required this.child});

  @override
  State<StatefulWidget> createState() {
    return _MainPageState();
  }
}

class _MainPageState extends State<HomePage> {
  BottomNavBarType _currentPage = BottomNavBarType.location;

  void _onBottomNavBarTap(BottomNavBarType type) {
    if (_currentPage == type) {
      return;
    }
    setState(() {
      _currentPage = type;
    });

    switch (type) {
      case BottomNavBarType.location:
        context.push(AppRoute.location.getPath);
        break;
      case BottomNavBarType.journey:
        context.push(AppRoute.journey.getPath);
        break;
      case BottomNavBarType.health:
        context.push(AppRoute.health.getPath);
        break;
      case BottomNavBarType.notification:
        context.push(AppRoute.notification.getPath);
        break;
      case BottomNavBarType.menu:
        context.push(AppRoute.menu.getPath);
        break;  
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: widget.child,
      ),
      
      bottomNavigationBar: CustomBottomNavigationBar(
        type: _currentPage,
        onTap: (BottomNavBarType type) {
          _onBottomNavBarTap(type);
        },
      ),
    );
  }
}
