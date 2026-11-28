import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/core/constants/firebase_constants/collections/firebase_collections.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';
import 'package:swift_bite/features/customer/orders/data/models/order_model.dart';
import 'package:swift_bite/features/customer/orders/data/models/order_record_model.dart';

abstract interface class OrderRemoteDataSource {
  Future<void> createOrder(OrderModel order);
  Stream<List<OrderEntity>> watchCustomerOrders({
    required String customerId,
    required DateTime since,
  });
  Stream<List<OrderEntity>> watchRecentOrders({required DateTime since});
  Future<void> updateOrderStatus({
    required String orderId,
    required String status,
  });
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final FirebaseFirestore firestore;

  const OrderRemoteDataSourceImpl({required this.firestore});

  @override
  Future<void> createOrder(OrderModel order) async {
    try {
      await firestore
          .collection(FirebaseCollections.ordersCollection)
          .add(order.toJson());
    } on FirebaseException catch (exception) {
      throw ServerException(exception.message ?? 'Could not place order.');
    }
  }

  @override
  Stream<List<OrderEntity>> watchCustomerOrders({
    required String customerId,
    required DateTime since,
  }) {
    return firestore
        .collection(FirebaseCollections.ordersCollection)
        .where('customerId', isEqualTo: customerId)
        .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(since))
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map(OrderRecordModel.fromFirestore).toList(),
        );
  }

  @override
  Stream<List<OrderEntity>> watchRecentOrders({required DateTime since}) {
    return firestore
        .collection(FirebaseCollections.ordersCollection)
        .where('createdAt', isGreaterThanOrEqualTo: Timestamp.fromDate(since))
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map(OrderRecordModel.fromFirestore).toList(),
        );
  }

  @override
  Future<void> updateOrderStatus({
    required String orderId,
    required String status,
  }) async {
    try {
      await firestore
          .collection(FirebaseCollections.ordersCollection)
          .doc(orderId)
          .update({'status': status});
    } on FirebaseException catch (exception) {
      throw ServerException(exception.message ?? 'Could not update order.');
    }
  }
}
