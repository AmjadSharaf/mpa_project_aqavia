import 'package:dartz/dartz.dart';

import '../../../../core/errors/failure.dart';
import '../Entities/user/user_entitty.dart';

abstract class Userrepository {
  Future<Either<Failure, UserEntitty>> getUser({required int id});
}

abstract class UserrepositoryName {
  Future<Either<Failure, UserEntitty>> getusername({required String name});
}
