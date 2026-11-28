import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:swift_bite/core/common/models/order_status.dart';
import 'package:swift_bite/features/customer/orders/domain/entities/order_submission_entity.dart';

class OrderModel {
  final OrderSubmissionEntity order;

  const OrderModel({required this.order});

  Map<String, dynamic> toJson() {
    return {
      'customerId': order.customerId,
      'items': order.items
          .map(
            (item) => {
              'productId': item.productId,
              'name': item.name,
              'price': item.price,
              'quantity': item.quantity,
            },
          )
          .toList(),
      'total': order.total,
      'status': OrderStatus.placed,
      'paymentMethod': 'Cash on delivery',
      'deliveryManId': null,
      'address': order.address,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
