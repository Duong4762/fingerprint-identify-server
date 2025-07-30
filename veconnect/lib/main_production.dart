import 'dart:async';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veconnect/application.dart';
import 'package:veconnect/core/data/sharepref/app_share_pref.dart';
import 'package:veconnect/core/language/locale_utils.dart';
import 'package:veconnect/core/notification/notification_manager.dart';
import 'package:veconnect/core/provider/providers.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:device_preview/device_preview.dart';

Future<void> main() async {
  await bootstrap(AppEnvironment.production);
}


enum AppEnvironment {
  production,
  development
}
late List<CameraDescription> cameras;

Future<void> bootstrap(AppEnvironment env) async {
  String dotEnvFileName = ".env";

  try {
    await runZonedGuarded(() async {
      WidgetsFlutterBinding.ensureInitialized();



      tz.initializeTimeZones();
      debugPrint("✅ Timezones initialized");

      final notificationManager = NotificationManagerImpl();
      await notificationManager.setupNotification();
      debugPrint("✅ Notifications set up");


      try {
        await dotenv.load(fileName: dotEnvFileName);
        debugPrint("✅ .env file loaded");
      } catch (e) {
        debugPrint("⚠️ Failed to load .env file: $e");
      }

      final prefs = await SharedPreferences.getInstance();
      final appSharePreference = AppSharePrefImpl(prefs);
      final LocaleUtils localeUtils = LocaleUtilsImpl(appSharePreference);
      cameras = await availableCameras();

      runApp(ProviderScope(
        overrides: [
          appSharePrefProvider.overrideWithValue(appSharePreference),
          localeUtilProvider.overrideWithValue(localeUtils),
          notificationManagerProvider.overrideWithValue(notificationManager),
        ],
        child: DevicePreview(
          enabled: false, // !kReleaseMode
          builder: (context) {
            return MyApplication();
          },
        ),
      ));
    }, (error, stack) {
      debugPrint("❌ Uncaught error in runZonedGuarded: $error\n$stack");
    });
  } catch (e, stack) {
    debugPrint("❌ Bootstrap error: $e\n$stack");
  }
}
