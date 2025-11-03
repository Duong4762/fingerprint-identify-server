import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:security_system/features/attandance/presentation/attandance_detail_page.dart';
import 'package:security_system/features/attandance/presentation/attandance_page.dart';
import 'package:security_system/features/auth/presentation/login_page.dart';
import 'package:security_system/features/history/presentation/history_page.dart';
import 'package:security_system/features/main_navigator/main_navigator_page.dart';

import 'features/home/presentation/home_page.dart';
part 'router.g.dart';

enum AppRoute{
  home,
  login,
  history,
  attandance,
  attandanceDetail,
}
extension RouterExt on AppRoute {
  String get getPath {
    return "/$name";
  }

  String get getSubPath {
    return name;
  }
}
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

@Riverpod(keepAlive: true)
class AppRouter extends _$AppRouter {
  @override
  GoRouter build() {
    return GoRouter(
        navigatorKey: _rootNavigatorKey,
        initialLocation: AppRoute.login.getPath,
        routes: [
          GoRoute(
            name: AppRoute.login.name,
            path: AppRoute.login.getPath,
            pageBuilder: (context, state) {
              return const MaterialPage(child: LoginPage());
            },
          ),
          ShellRoute(
            navigatorKey: _shellNavigatorKey,
            builder: (context, state, child) {
              return MainNavigatorPage(child: child);
            },
            routes: [
              GoRoute(
                name: AppRoute.home.name,
                path: AppRoute.home.getPath,
                pageBuilder: (context, state) {
                  return const NoTransitionPage(child: HomePage());
                },
              ),
              GoRoute(
                name: AppRoute.history.name,
                path: AppRoute.history.getPath,
                pageBuilder: (context, state) {
                  return const NoTransitionPage(child: HistoryPage());
                },
              ),
              GoRoute(
                name: AppRoute.attandance.name,
                path: AppRoute.attandance.getPath,
                pageBuilder: (context, state) {
                  return const NoTransitionPage(child: AttandancePage());
                },
              ),
            ],
          ),
          GoRoute(
            name: AppRoute.attandanceDetail.name,
            path: AppRoute.attandanceDetail.getPath,
            pageBuilder: (context, state) {
              return const MaterialPage(child: AttandanceDetailPage());
            },
          ),
        ]
    );
  }
}