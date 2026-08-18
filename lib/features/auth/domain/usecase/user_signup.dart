import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/common/entities/user_entity.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/core/usecase/usecase.dart';
import 'package:swift_bite/features/auth/domain/repository/auth_repository.dart';

class UserSignUp implements Usecase<UserEntity, UserSignUpParams> {
  final AuthRepository authRepository;

  UserSignUp({required this.authRepository});
  @override
  Future<Either<Failure, UserEntity>> call(UserSignUpParams params) {
    return authRepository.signup(
      name: params.name,
      email: params.email,
      password: params.password,
      phone: params.phone,
      role: params.role,
    );
  }
}

class UserSignUpParams {
  final String name;
  final String email;
  final String password;
  final String phone;
  final String role;

  UserSignUpParams({
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    required this.role,
  });
}
