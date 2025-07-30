import 'package:shared_preferences/shared_preferences.dart';

part 'app_share_pref_key.dart';
part 'app_share_pref_impl.dart';

abstract class AppSharePreference {
  Future<bool> saveInt({required AppSharePrefKey key, int value = 0});

  Future<bool> saveString({required AppSharePrefKey key, required String value});

  Future<bool> saveDouble({required AppSharePrefKey key, double value = 0.0});

  Future<bool> saveListString({required AppSharePrefKey key, required List<String> value});

  Future<bool> saveBool({required AppSharePrefKey key, required bool value});

  Future<bool> removeWithKey({required AppSharePrefKey key});

  Future<bool> has(AppSharePrefKey key);

  Object? getValue({required AppSharePrefKey key});

  String? getString({required AppSharePrefKey key});

  bool? getBool({required AppSharePrefKey key});

  int? getInt({required AppSharePrefKey key});

  double? getDouble({required AppSharePrefKey key});

  List<String>? getListString({required AppSharePrefKey key});

  Future<bool> clear();
}
