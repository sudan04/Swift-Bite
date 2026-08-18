import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/core/usecase/usecase.dart';
import 'package:swift_bite/features/auth/domain/repository/auth_repository.dart';

class UserLogOut implements Usecase<String, NoParams> {
  final AuthRepository authRepository;

  UserLogOut({required this.authRepository});
  @override
  Future<Either<Failure, String>> call(NoParams params) async {
    return await authRepository.signOut();
  }
}
