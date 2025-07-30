import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:veconnect/core/app_env_info/app_info.dart';
import 'package:veconnect/core/data/database/dao/user_dao.dart';
import 'package:veconnect/core/data/database/entity/user_entity.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

part 'app_database.g.dart';

LazyDatabase _openDbConnect() {
  return LazyDatabase(() async {
    /// Get folder save database
    final dbFolder = await getApplicationDocumentsDirectory();
    if (!await dbFolder.exists()) {
      await dbFolder.create(recursive: true);
    }
    String nameDB = await getPackageName() + '.sqlite';

    /// Create file in database
    final file = File(path.join(dbFolder.path, nameDB));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [
  UserEntity
], daos: [
  UserDao,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openDbConnect());

  @override
  int get schemaVersion => 1;
}
