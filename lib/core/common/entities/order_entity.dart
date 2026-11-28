import 'package:equatable/equatable.dart';
import 'package:swift_bite/core/common/entities/order_item_entity.dart';

class OrderEntity extends Equatable {
  final String id;
  final String customerId;
  final List<OrderItemEntity> items;
  final double totalAmount;
  final String status;
  final String paymentMethod;
  final String deliveryAddress;
  final String? deliveryManId;
  final DateTime createdAt;

  const OrderEntity({
    required this.id,
    required this.customerId,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.paymentMethod,
    required this.deliveryAddress,
    this.deliveryManId,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    customerId,
    items,
    totalAmount,
    status,
    paymentMethod,
    deliveryAddress,
    deliveryManId,
    createdAt,
  ];
}
