import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:swift_bite/core/common/models/user_roles.dart';
import 'package:swift_bite/core/constants/firebase_constants/collections/firebase_collections.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';
import 'package:swift_bite/features/auth/data/models/user_model.dart';

abstract interface class AuthRemoteDataSource {
  User? get currentUserSession;

  Future<UserModel> signup({
    required String name,
    required String email,
    required String password,
    required String phone,
  });

  Future<UserModel> signin({required String email, required String password});

  Future<UserModel?> getCurrentUserData();

  Future<String> signOut();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth fireAuth;
  final FirebaseFirestore fireStore;

  AuthRemoteDataSourceImpl({required this.fireAuth, required this.fireStore});

  @override
  User? get currentUserSession => fireAuth.currentUser;

  @override
  Future<UserModel> signin({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential response = await fireAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw ServerException("User is null");
      }

      final userData = await getCurrentUserData();

      if (userData == null) {
        throw ServerException("User data not found!");
      }

      return userData;
    } on FirebaseAuthException catch (e) {
      throw ServerException(e.message ?? e.code);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> signup({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      final UserCredential response = await fireAuth
          .createUserWithEmailAndPassword(email: email, password: password);

      if (response.user == null) {
        throw ServerException("User is null!");
      }

      await response.user!.updateDisplayName(name);

      final userModel = UserModel(
        id: response.user!.uid,
        name: name,
        email: email,
        phone: phone,
        role: UserRoles.customer,
      );

      await fireStore
          .collection(FirebaseCollections.usersCollection)
          .doc(response.user!.uid)
          .set(userModel.toJson());

      return userModel;
    } on FirebaseAuthException catch (e) {
      throw ServerException(e.message ?? e.code);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel?> getCurrentUserData() async {
    try {
      final session = currentUserSession;

      if (session != null) {
        final userDoc = await fireStore
            .collection(FirebaseCollections.usersCollection)
            .doc(session.uid)
            .get();

        if (!userDoc.exists) {
          return null;
        }

        return UserModel.fromJson(userDoc.data()!);
      }

      return null;
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<String> signOut() async {
    try {
      await fireAuth.signOut();

      return "Signed out successfully!";
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
