import 'package:dartz/dartz.dart';
import 'package:project/features/user/domain/Entities/user/user_entitty.dart';
import 'package:project/features/user/domain/Repositories/userRepository.dart';

import '../../../../core/connection/network_info.dart';

import '../../../../core/errors/failure.dart';



import '../datasources/user_remote_data_source.dart';
import '../datasources/user_local_data_source.dart';
import '../mappers/user_mapper.dart';

class UserRepoImpl implements Userrepository {
  final UserRemoteDataSource remoteDataSource;
  final UserLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  UserRepoImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, UserEntitty>> getUser({required int id}) async {
    // نقرر من أين نأتي بالبيانات
    if (await networkInfo.isConnected) {
      
        print('REPOSITORY → REMOTE');

        // 1️⃣ جلب من API
        final remoteUser = await remoteDataSource.getUser(id);

        // 2️⃣ تخزين في Hive
        await localDataSource.cacheUser(
          UserMapper.toHive(remoteUser),
        );

        // 3️⃣ إرجاع Entity
        return Right(remoteUser);
      
    } else {
      
        print('REPOSITORY → LOCAL');

        // 1️⃣ جلب من Hive
        final localUser = await localDataSource.getLastUser();

        // 2️⃣ تحويل HiveModel → Entity
        final user = UserMapper.fromHive(localUser!);

        return Right(user);
      
    }
  }
}
