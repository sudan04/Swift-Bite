import 'package:fpdart/fpdart.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:swift_bite/core/common/entities/user_entity.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';
import 'package:swift_bite/core/network/connection_checker.dart';
import 'package:swift_bite/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:swift_bite/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  final ConnectionChecker connectionChecker;

  AuthRepositoryImpl({
    required this.authRemoteDataSource,
    required this.connectionChecker,
  });

  @override
  Future<Either<Failure, UserEntity>> signin({
    required String email,
    required String password,
  }) async {
    return _getUser(
      () async =>
          await authRemoteDataSource.signin(email: email, password: password),
    );
  }

  @override
  Future<Either<Failure, UserEntity>> signup({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String role,
  }) async {
    return _getUser(
      () async => await authRemoteDataSource.signup(
        name: name,
        email: email,
        password: password,
        phone: phone,
        role: role,
      ),
    );
  }

  Future<Either<Failure, UserEntity>> _getUser(
    Future<UserEntity> Function() fn,
  ) async {
    try {
      if (!await (connectionChecker.isConnected)) {
        return left(Failure("No Internet connection, try again!"));
      }
      final UserEntity user = await fn();

      return right(user);
    } on FirebaseAuthException catch (e) {
      return left(Failure(e.message ?? e.code));
    } on ServerException catch (e) {
      return left(Failure(e.message));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> currentUser() async {
    try {
      if (!await (connectionChecker.isConnected)) {
        final session = authRemoteDataSource.currentUserSession;

        if (session == null) {
          return left(Failure("User not logged in!"));
        }

        final user = await authRemoteDataSource.getCurrentUserData();
        return right(user!);
      }

      final user = await authRemoteDataSource.getCurrentUserData();

      if (user == null) {
        return left(Failure("User not logged in!!"));
      }

      return right(user);
    } on ServerException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure("Something went wrong!"));
    }
  }

  @override
  Future<Either<Failure, String>> signOut() async {
    try {
      final msg = await authRemoteDataSource.signOut();

      return right(msg);
    } on ServerException catch (e) {
      return left(Failure(e.toString()));
    } catch (e) {
      return left(Failure("Something went wrong!"));
    }
  }
}
