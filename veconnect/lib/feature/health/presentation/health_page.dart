import 'package:flutter/material.dart';
import 'package:veconnect/core/utils/extensions/extensions.dart';
import 'package:veconnect/feature/health/presentation/common_tile.dart';
import 'package:veconnect/feature/health/presentation/health_tile.dart';
import 'package:veconnect/gen/app_size.dart';
class HealthPage extends StatefulWidget {
  const HealthPage({super.key});

  @override
  State<HealthPage> createState() => _HealthPageState();
}

class _HealthPageState extends State<HealthPage> with SingleTickerProviderStateMixin{
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }
  @override
  Widget build(BuildContext context) {
    final List<CommonTile> items = [
      CommonTile(),
      CommonTile(),
      CommonTile()
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        foregroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 0,
        backgroundColor: Colors.grey[100],
        automaticallyImplyLeading: false,
        bottom: TabBar(
          labelColor: Colors.black,
          labelStyle: context.getTextTheme().titleLarge?.copyWith(fontSize: AppSize.size16),
          dividerHeight: 0,
          indicatorColor: Colors.red,
          unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w100),
          controller: _tabController,
          tabs: [
            Tab(text: 'Kỹ thuật'),
            Tab(text: 'Bảo dưỡng'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          HealthTile(items: items),
          Center(child: Text('Nội dung Trang 2')),
        ],
      ),
    );
  }
}

