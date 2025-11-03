import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:security_system/application.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/data/sharepref/app_share_pref.dart';
import 'core/provider/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('vi_VN', "");
  Intl.defaultLocale = 'vi_VN';
  try {
    await dotenv.load(fileName: '.env');
  } catch (e) {
    debugPrint('ENV not found, using defaults: $e');
  }
  final prefs = await SharedPreferences.getInstance();
  final appSharePreference = AppSharePrefImpl(prefs);
  runApp(
      ProviderScope(
          overrides: [
            appSharePrefProvider.overrideWithValue(appSharePreference),
          ],
          child: const MyApplication())
  );
}

