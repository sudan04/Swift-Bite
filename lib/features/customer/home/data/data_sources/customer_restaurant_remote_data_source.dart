import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';
import 'package:swift_bite/features/customer/home/data/model/customer_restaurant_model.dart';

abstract class CustomerRestaurantRemoteDataSource {
  Future<List<CustomerRestaurantModel>> getAllRestaurants();
}

class CustomerRestaurantRemoteDataSourceImpl
    implements CustomerRestaurantRemoteDataSource {
  final FirebaseFirestore firestore;

  CustomerRestaurantRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<CustomerRestaurantModel>> getAllRestaurants() async {
    try {
      final snapshot = await firestore.collection('restaurants').get();
      return snapshot.docs
          .map((doc) => CustomerRestaurantModel.fromJson(doc.id, doc.data()))
          .toList();
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Failed to fetch restaurants');
    }
  }
}
