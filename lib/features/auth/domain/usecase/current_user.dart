import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/common/entities/user_entity.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/core/usecase/usecase.dart';
import 'package:swift_bite/features/auth/domain/repository/auth_repository.dart';

class CurrentUser implements Usecase<UserEntity, NoParams> {
  final AuthRepository authRepository;
  CurrentUser({required this.authRepository});
  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) async {
    return await authRepository.currentUser();
  }
}