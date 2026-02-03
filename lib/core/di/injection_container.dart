import 'package:dio/dio.dart';
import 'package:data_connection_checker_tv/data_connection_checker.dart';
import 'package:get_it/get_it.dart';
import 'package:project/features/user/data/Repository%20Implementation/userRepoImpl.dart';
import 'package:project/features/user/domain/Repositories/userRepository.dart';

import '../../features/user/Presentation/manager/user_cubit.dart';
import '../../features/user/data/DataSources/user_local_data_source.dart';
import '../../features/user/data/DataSources/user_remote_data_source.dart';
import '../../features/user/domain/UseCases/getuser_use_case.dart';
import '../connection/network_info.dart';
import '../databases/api/dio_consumer.dart';
import '../databases/cache/cache_helper.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Cubit
  sl.registerFactory(() => UserCubit(getUser: sl()));

  //! UseCases
  sl.registerLazySingleton(() => GetuserUseCase(sl()));

  //! Repository
  sl.registerLazySingleton<Userrepository>(
    () => UserRepoImpl(
      networkInfo: sl(),
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  //! Data Sources
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(api: sl()),
  );

  sl.registerLazySingleton<UserLocalDataSource>(() => UserLocalDataSourceimp());

  //! Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  //! External
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => DataConnectionChecker());
  sl.registerLazySingleton(() => DioConsumer(dio: sl()));

  await CacheHelper.init();
  sl.registerLazySingleton(() => CacheHelper());
}
