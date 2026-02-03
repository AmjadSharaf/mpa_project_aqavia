

import 'package:bloc/bloc.dart';
import 'package:project/features/user/Presentation/manager/user__state.dart';
import 'package:project/features/user/domain/UseCases/getuser_use_case.dart';

import '../../../../core/params/params.dart';

class UserCubit extends Cubit<UserState> {
  final GetuserUseCase getUser;

  UserCubit({required this.getUser}) : super(UserInitial());

  Future<void> fetchUser(int id) async {
    emit(UserLoading());

    final result = await getUser(
      params: UserParams(id: id.toString()),
    );

    result.fold(
      (failure) => emit(UserError(failure.errMessage)),
      (user) => emit(UserLoaded(user)),
    );
  }
}
