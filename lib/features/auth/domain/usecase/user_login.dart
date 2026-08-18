import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/common/entities/user_entity.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/core/usecase/usecase.dart';
import 'package:swift_bite/features/auth/domain/repository/auth_repository.dart';

class UserLogIn implements Usecase<UserEntity, UserSigninParams> {
  final AuthRepository authRepository;

  UserLogIn({required this.authRepository});
  @override
  Future<Either<Failure, UserEntity>> call(UserSigninParams params) async {
    return await authRepository.signin(
      email: params.email,
      password: params.password,
    );
  }
}

class UserSigninParams {
  final String email;
  final String password;

  UserSigninParams({required this.email, required this.password});
}
