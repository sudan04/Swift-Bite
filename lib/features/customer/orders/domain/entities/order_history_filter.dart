import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/core/common/models/order_status.dart';

class OrderHistoryFilter {
  static const maximumAge = Duration(days: 30);

  const OrderHistoryFilter._();

  static List<OrderEntity> current(
    List<OrderEntity> orders, {
    required DateTime now,
  }) {
    return orders
        .where(
          (order) =>
              _isRecent(order, now) && OrderStatus.isActive(order.status),
        )
        .toList();
  }

  static List<OrderEntity> past(
    List<OrderEntity> orders, {
    required DateTime now,
    required Duration range,
  }) {
    final cutoff = now.subtract(range);
    return orders
        .where(
          (order) =>
              _isRecent(order, now) &&
              !OrderStatus.isActive(order.status) &&
              !order.createdAt.isBefore(cutoff),
        )
        .toList();
  }

  static bool _isRecent(OrderEntity order, DateTime now) =>
      !order.createdAt.isBefore(now.subtract(maximumAge));
}
