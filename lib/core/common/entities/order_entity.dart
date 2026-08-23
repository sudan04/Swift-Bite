import 'package:equatable/equatable.dart';
import 'package:swift_bite/core/common/entities/order_item_entity.dart';

class OrderEntity extends Equatable {
  final String id;
  final int orderNumber;
  final String customerId;
  final String restaurantId;

  final List<OrderItemEntity> items;

  final double totalAmount;

  final String status;
  final String paymentMethod;
  final String? deliveryAddress;

  final DateTime createdAt;

  const OrderEntity({
    required this.id,
    required this.orderNumber,
    required this.customerId,
    required this.restaurantId,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.paymentMethod,
    this.deliveryAddress,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    orderNumber,
    customerId,
    restaurantId,
    items,
    totalAmount,
    status,
    paymentMethod,
    deliveryAddress,
    createdAt,
  ];
}
