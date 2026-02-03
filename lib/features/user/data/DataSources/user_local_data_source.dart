import 'package:hive/hive.dart';

import '../Model/Hive/user_hive_model.dart';

abstract class UserLocalDataSource {
  Future<void> cacheUser(UserHiveModel user);
  Future<UserHiveModel?> getLastUser();
}

class UserLocalDataSourceimp implements UserLocalDataSource {
  static const String boxName = 'userBox';
  @override
  Future<void> cacheUser(UserHiveModel user) async {
    final box = await Hive.openBox<UserHiveModel>(boxName);
    await box.put('CACHED_USER', user);
  }

  @override
  Future<UserHiveModel?> getLastUser() async {
    final box = await Hive.openBox<UserHiveModel>(boxName);
    final user = box.get('CACHED_USER');
    return user;
    //   if (user != null) {

    //   } else {
    //     throw CacheException();
    //   }
  }
}
