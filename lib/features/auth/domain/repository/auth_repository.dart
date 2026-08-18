import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/common/entities/user_entity.dart';
import 'package:swift_bite/core/error/failure.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, UserEntity>> signup({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String role,
  });

  Future<Either<Failure, UserEntity>> signin({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> currentUser();

  Future<Either<Failure, String>> signOut();
}
