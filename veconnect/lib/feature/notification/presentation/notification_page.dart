import 'package:flutter/material.dart';
import 'package:veconnect/core/utils/extensions/extensions.dart';
import 'package:veconnect/gen/app_size.dart';
class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> with SingleTickerProviderStateMixin{
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }
  @override
  Widget build(BuildContext context) {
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
            Tab(text: 'Cảnh báo'),
            Tab(text: 'Thông báo'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Center(
              child: Text('Nội dung Trang 1')
          ),
          Center(child: Text('Nội dung Trang 2')),
        ],
      ),
    );
  }
}
