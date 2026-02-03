import 'package:dartz/dartz.dart';
import 'package:project/core/errors/failure.dart';
import 'package:project/core/params/params.dart';
import 'package:project/features/user/domain/Entities/user/user_entitty.dart';
import 'package:project/features/user/domain/Repositories/userRepository.dart';

class GetuserUseCase {
  final Userrepository repository;
  GetuserUseCase(this.repository);
  Future<Either<Failure, UserEntitty>> call({required UserParams params}) {
    // return repository.getUser(id: params.id);
    return repository.getUser(id: int.parse(params.id));
  }
}
