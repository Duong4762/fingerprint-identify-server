import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veconnect/core/language/locale_provider.dart';
import 'package:veconnect/core/provider/providers.dart';
import 'package:veconnect/core/utils/constant.dart';
import 'package:veconnect/core/utils/theme_utils.dart';
import 'package:veconnect/generated/l10n.dart';
import 'package:veconnect/router.dart';

class MyApplication extends ConsumerWidget {
  const MyApplication({super.key});

  void handleNotification(WidgetRef ref) {
    ref.read(notificationManagerProvider).notificationStreamAction.stream.listen((event) {

    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(appLocaleProvider);
    final router = ref.read(appRouterProvider);
    return MaterialApp.router(
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
      locale: locale,
      supportedLocales: S.delegate.supportedLocales,
      title: AppConstant.appName,
      theme: ThemeUtils.getInstance.lightTheme,
      themeMode: ThemeMode.light,
    );
  }
}
