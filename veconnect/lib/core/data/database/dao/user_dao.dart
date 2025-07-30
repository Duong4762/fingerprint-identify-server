import 'package:drift/drift.dart';
import 'package:veconnect/core/data/database/app_database.dart';
import 'package:veconnect/core/data/database/entity/user_entity.dart';

part 'user_dao.g.dart';

@DriftAccessor(tables: [UserEntity])
class UserDao extends DatabaseAccessor<AppDatabase> with _$UserDaoMixin {
  UserDao(super.db);

  Future<int> insertUser(UserEntityCompanion userEntityData) {
    return into(userEntity).insert(userEntityData);
  }

  Future<bool> updateUser(UserEntityCompanion entityCompanion){
    return update(userEntity).replace(entityCompanion);
  }
}
