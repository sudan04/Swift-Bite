import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:swift_bite/core/common/models/user_roles.dart';
import 'package:swift_bite/core/constants/firebase_constants/collections/firebase_collections.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';
import 'package:swift_bite/firebase_options.dart';
import 'package:swift_bite/features/admin/delivery_staff/domain/entities/delivery_staff_entity.dart';

abstract interface class DeliveryStaffRemoteDataSource {
  Stream<List<DeliveryStaffEntity>> watchDeliveryStaff();

  Future<void> createDeliveryStaff({
    required String name,
    required String email,
    required String phone,
    required String password,
  });

  Future<void> updateDeliveryStaff({
    required String id,
    required String name,
    required String email,
    required String phone,
  });

  Future<void> deleteDeliveryStaff(String id);
}

class DeliveryStaffRemoteDataSourceImpl
    implements DeliveryStaffRemoteDataSource {
  static const _secondaryAppName = 'delivery-staff-account';

  final FirebaseFirestore firestore;

  DeliveryStaffRemoteDataSourceImpl({required this.firestore});

  @override
  Stream<List<DeliveryStaffEntity>> watchDeliveryStaff() {
    return firestore
        .collection(FirebaseCollections.usersCollection)
        .where('role', isEqualTo: UserRoles.delivery)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = doc.data();
            return DeliveryStaffEntity(
              id: doc.id,
              name: data['name'] as String? ?? '',
              email: data['email'] as String? ?? '',
              phone: data['phone'] as String? ?? '',
              createdAt: data['createdAt'] as Timestamp?,
            );
          }).toList(),
        );
  }

  @override
  Future<void> createDeliveryStaff({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    FirebaseApp? secondaryApp;
    try {
      secondaryApp = Firebase.apps
          .where((app) => app.name == _secondaryAppName)
          .firstOrNull;
      secondaryApp ??= await Firebase.initializeApp(
        name: _secondaryAppName,
        options: DefaultFirebaseOptions.currentPlatform,
      );

      final secondaryAuth = FirebaseAuth.instanceFor(app: secondaryApp);
      UserCredential credential;
      try {
        credential = await secondaryAuth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
      } on FirebaseAuthException catch (exception) {
        if (exception.code != 'email-already-in-use') rethrow;

        credential = await secondaryAuth.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
        final recoveredUser = credential.user;
        if (recoveredUser == null) {
          throw ServerException('Could not sign in to the existing account.');
        }
        final existingProfile = await firestore
            .collection(FirebaseCollections.usersCollection)
            .doc(recoveredUser.uid)
            .get();
        if (existingProfile.exists) {
          throw ServerException('An account with this email already exists.');
        }
      }

      final user = credential.user;
      if (user == null) {
        throw ServerException('Could not create delivery account.');
      }

      await user.updateDisplayName(name);
      await firestore
          .collection(FirebaseCollections.usersCollection)
          .doc(user.uid)
          .set({
            'id': user.uid,
            'name': name,
            'email': email,
            'phone': phone,
            'role': UserRoles.delivery,
            'createdAt': FieldValue.serverTimestamp(),
          });
    } on FirebaseAuthException catch (exception) {
      throw ServerException(exception.message ?? exception.code);
    } on FirebaseException catch (exception) {
      throw ServerException(exception.message ?? exception.code);
    } catch (exception) {
      throw ServerException(exception.toString());
    } finally {
      await secondaryApp?.delete();
    }
  }

  @override
  Future<void> updateDeliveryStaff({
    required String id,
    required String name,
    required String email,
    required String phone,
  }) async {
    await firestore
        .collection(FirebaseCollections.usersCollection)
        .doc(id)
        .update({'name': name, 'email': email, 'phone': phone});
  }

  @override
  Future<void> deleteDeliveryStaff(String id) async {
    await firestore
        .collection(FirebaseCollections.usersCollection)
        .doc(id)
        .delete();
  }
}
