import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:veconnect/core/data/sharepref/app_share_pref.dart';
import 'package:veconnect/core/utils/constant.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:veconnect/feature/health/presentation/health_page.dart';
import 'package:veconnect/feature/journey/presentation/journey_page.dart';
import 'package:veconnect/feature/location/presentation/location_page.dart';
import 'package:veconnect/feature/notification/presentation/notification_page.dart';
import 'core/provider/providers.dart';
import 'package:veconnect/feature/menu/presentation/menu_page.dart';
import 'feature/home/home_page.dart';

part 'router.g.dart';

enum AppRoute {
  home,
  location,
  journey,
  health,
  notification,
  menu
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
    final sharePref = ref.watch(appSharePrefProvider);
    return GoRouter(
        initialLocation: AppRoute.location.getPath,
        navigatorKey: _rootNavigatorKey,
        routes: [
          ShellRoute(
            navigatorKey: _shellNavigatorKey,
            builder: (context, state, child) {
              return HomePage(child: child);
            },
            routes: [
              GoRoute(
                name: AppRoute.location.name,
                path: AppRoute.location.getPath,
                pageBuilder: (context, state) {
                  return NoTransitionPage(child: LocationPage());
                },
              ),
              GoRoute(
                name: AppRoute.journey.name,
                path: AppRoute.journey.getPath,
                pageBuilder: (context, state) {
                  return const NoTransitionPage(child: JourneyPage());
                },
              ),
              GoRoute(
                name: AppRoute.health.name,
                path: AppRoute.health.getPath,
                pageBuilder: (context, state) {
                  return NoTransitionPage(child: HealthPage());
                },
              ),
              GoRoute(
                name: AppRoute.notification.name,
                path: AppRoute.notification.getPath,
                pageBuilder: (context, state) {
                  return const NoTransitionPage(child: NotificationPage());
                },
              ),
              GoRoute(
                name: AppRoute.menu.name,
                path: AppRoute.menu.getPath,
                pageBuilder: (context, state) {
                  return const NoTransitionPage(child: MenuPage());
                },
              ),
            ],
          ),
        ],
        // redirect: (context, state) async {
        //   final isOnboardingShown = sharePref.getInt(key: AppSharePrefKey.showOnboarding) == 1;
        //   final hasCompletedOnboarding = sharePref.getBool(key: AppSharePrefKey.hasCompletedOnboarding) ?? false;
        //   final token = sharePref.getString(key: AppSharePrefKey.tokenUser);
        //   if (!isOnboardingShown) {
        //
        //   }
        //   if (hasCompletedOnboarding){
        //     if (token == null || token.isEmpty) {
        //       return AppConstant.forwardSlash;
        //     }
        //     if (token.isNotEmpty && state.matchedLocation == AppConstant.forwardSlash){
        //       return AppRoute.menu.getPath;
        //     }
        //   }
        //   return state.path;
        // }
    );
  }
}
