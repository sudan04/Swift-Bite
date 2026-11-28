import 'package:flutter_test/flutter_test.dart';
import 'package:swift_bite/core/common/entities/order_item_entity.dart';
import 'package:swift_bite/features/customer/orders/data/models/order_model.dart';
import 'package:swift_bite/features/customer/orders/domain/entities/order_submission_entity.dart';

void main() {
  test('serializes a cash-on-delivery order for the orders collection', () {
    const order = OrderSubmissionEntity(
      customerId: 'customer-1',
      items: [
        OrderItemEntity(
          productId: 'menu-1',
          name: 'Momo',
          price: 250,
          quantity: 2,
        ),
      ],
      total: 500,
      address: 'Kathmandu',
    );

    final json = OrderModel(order: order).toJson();

    expect(json['customerId'], 'customer-1');
    expect(json['items'], [
      {'productId': 'menu-1', 'name': 'Momo', 'price': 250, 'quantity': 2},
    ]);
    expect(json['total'], 500);
    expect(json['status'], 'placed');
    expect(json['paymentMethod'], 'Cash on delivery');
    expect(json['deliveryManId'], isNull);
    expect(json['address'], 'Kathmandu');
    expect(json['createdAt'], isNotNull);
  });
}
