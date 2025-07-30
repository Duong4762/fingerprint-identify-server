import 'package:veconnect/core/data/database/app_database.dart';
import 'package:veconnect/core/data/sharepref/app_share_pref.dart';
import 'package:veconnect/core/language/locale_utils.dart';
import 'package:veconnect/core/notification/notification_manager.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:riverpod/riverpod.dart';


part 'providers.g.dart';

/// This class using provide app component with keepAlive is True
/// Keeping alive for app database
@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
}

/// Keeping alive for life cycle app
/// Throw Exception for initialized value from main function
@Riverpod(keepAlive: true)
AppSharePreference appSharePref(Ref ref) {
  return throw UnimplementedError();
}

/// Keeping alive for life cycle app
/// Throw Exception for initialized value from main function
@Riverpod(keepAlive: true)
LocaleUtils localeUtil(Ref ref) {
  return throw UnimplementedError();
}

/// Keeping alive for life cycle app
/// Throw Exception for initialized value from main function
@Riverpod(keepAlive: true)
NotificationManager notificationManager(Ref ref) {
  throw UnimplementedError();
}

