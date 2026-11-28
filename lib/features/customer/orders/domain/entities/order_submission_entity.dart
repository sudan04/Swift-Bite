import 'package:equatable/equatable.dart';
import 'package:swift_bite/core/common/entities/order_item_entity.dart';

class OrderSubmissionEntity extends Equatable {
  final String customerId;
  final List<OrderItemEntity> items;
  final double total;
  final String address;

  const OrderSubmissionEntity({
    required this.customerId,
    required this.items,
    required this.total,
    required this.address,
  });

  @override
  List<Object?> get props => [customerId, items, total, address];
}
