import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:security_system/router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text('Trang chủ'),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              icon: Icon(Icons.logout, color: Colors.red,),
              onPressed: () {
                context.go(AppRoute.login.getPath);
              },
            ),
          ),
        ],
      ),
      body: Center(child: Text('Trang chủ')),
    );
  }
}
