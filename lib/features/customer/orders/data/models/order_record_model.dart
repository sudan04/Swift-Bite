import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/core/common/entities/order_item_entity.dart';

class OrderRecordModel {
  static OrderEntity fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) {
    final data = document.data();
    if (data == null) {
      throw FormatException('Order ${document.id} has no data.');
    }

    final rawItems = data['items'];
    if (rawItems is! List) {
      throw FormatException('Order ${document.id} has invalid items.');
    }

    final items = rawItems.map((rawItem) {
      if (rawItem is! Map) {
        throw FormatException('Order ${document.id} has an invalid item.');
      }
      final item = Map<String, dynamic>.from(rawItem);
      return OrderItemEntity(
        productId: _requiredString(item, 'productId', document.id),
        name: _requiredString(item, 'name', document.id),
        price: _requiredNumber(item, 'price', document.id).toDouble(),
        quantity: _requiredNumber(item, 'quantity', document.id).toInt(),
      );
    }).toList();

    final rawCreatedAt = data['createdAt'];
    final createdAt = switch (rawCreatedAt) {
      Timestamp timestamp => timestamp.toDate(),
      DateTime dateTime => dateTime,
      _ => throw FormatException(
        'Order ${document.id} has an invalid creation date.',
      ),
    };

    final rawDeliveryManId = data['deliveryManId'];
    if (rawDeliveryManId != null && rawDeliveryManId is! String) {
      throw FormatException(
        'Order ${document.id} has an invalid delivery man.',
      );
    }

    return OrderEntity(
      id: document.id,
      customerId: _requiredString(data, 'customerId', document.id),
      items: items,
      totalAmount: _requiredNumber(data, 'total', document.id).toDouble(),
      status: _requiredString(data, 'status', document.id),
      paymentMethod: _requiredString(data, 'paymentMethod', document.id),
      deliveryAddress: _requiredString(data, 'address', document.id),
      deliveryManId: rawDeliveryManId as String?,
      createdAt: createdAt,
    );
  }

  static String _requiredString(
    Map<String, dynamic> data,
    String key,
    String orderId,
  ) {
    final value = data[key];
    if (value is! String) {
      throw FormatException('Order $orderId has an invalid $key.');
    }
    return value;
  }

  static num _requiredNumber(
    Map<String, dynamic> data,
    String key,
    String orderId,
  ) {
    final value = data[key];
    if (value is! num) {
      throw FormatException('Order $orderId has an invalid $key.');
    }
    return value;
  }
}
