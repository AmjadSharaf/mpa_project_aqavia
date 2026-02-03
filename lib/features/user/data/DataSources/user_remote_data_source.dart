import 'package:project/core/databases/api/dio_consumer.dart';
import 'package:project/core/databases/api/end_points.dart';


import 'package:project/features/user/data/Model/user_model.dart';

abstract class UserRemoteDataSource {
  Future<UserModel> getUser(int id);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final DioConsumer api;
  UserRemoteDataSourceImpl({required this.api});

  @override
  Future<UserModel> getUser(int id) async {
    print('REMOTE CALLED');

    final response = await api.get("${EndPoints.user}/$id");
    return UserModel.fromJson(response);
  }
}
