import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:swift_bite/core/constants/firebase_constants/collections/firebase_collections.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';
import '../models/restaurant_profile_model.dart';

abstract class RestaurantProfileRemoteDataSource {
  Future<RestaurantProfileModel> getRestaurantProfile({
    required String restaurantId,
    String? ownerEmail,
  });
}

class RestaurantProfileRemoteDataSourceImpl
    implements RestaurantProfileRemoteDataSource {
  final FirebaseFirestore firestore;

  RestaurantProfileRemoteDataSourceImpl({required this.firestore});

  @override
  Future<RestaurantProfileModel> getRestaurantProfile({
    required String restaurantId,
    String? ownerEmail,
  }) async {
    try {
      final doc = await firestore
          .collection(FirebaseCollections.restaurantCollection)
          .doc(FirebaseCollections.restaurantDocument)
          .get();

      if (!doc.exists) {
        throw ServerException('Restaurant profile not found');
      }

      return RestaurantProfileModel.fromJson(
        doc.id,
        doc.data()!,
        ownerEmail: ownerEmail,
      );
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to fetch profile');
    }
  }
}
