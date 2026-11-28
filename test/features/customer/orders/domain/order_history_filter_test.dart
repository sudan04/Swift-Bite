import 'package:flutter_test/flutter_test.dart';
import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/core/common/models/order_status.dart';
import 'package:swift_bite/features/customer/orders/domain/entities/order_history_filter.dart';

void main() {
  final now = DateTime(2026, 1, 31, 12);

  test('current orders exclude completed and older-than-month orders', () {
    final orders = [
      _order(
        'active',
        OrderStatus.preparing,
        now.subtract(const Duration(days: 2)),
      ),
      _order(
        'delivered',
        OrderStatus.delivered,
        now.subtract(const Duration(days: 1)),
      ),
      _order('old', OrderStatus.placed, now.subtract(const Duration(days: 31))),
    ];

    final result = OrderHistoryFilter.current(orders, now: now);

    expect(result.map((order) => order.id), ['active']);
  });

  test('past orders support seven-day and one-month ranges', () {
    final orders = [
      _order(
        'recent',
        OrderStatus.delivered,
        now.subtract(const Duration(days: 3)),
      ),
      _order(
        'older',
        OrderStatus.cancelled,
        now.subtract(const Duration(days: 20)),
      ),
      _order(
        'active',
        OrderStatus.preparing,
        now.subtract(const Duration(days: 2)),
      ),
      _order(
        'too-old',
        OrderStatus.delivered,
        now.subtract(const Duration(days: 31)),
      ),
    ];

    final sevenDayOrders = OrderHistoryFilter.past(
      orders,
      now: now,
      range: const Duration(days: 7),
    );
    final monthlyOrders = OrderHistoryFilter.past(
      orders,
      now: now,
      range: const Duration(days: 30),
    );

    expect(sevenDayOrders.map((order) => order.id), ['recent']);
    expect(monthlyOrders.map((order) => order.id), ['recent', 'older']);
  });
}

OrderEntity _order(String id, String status, DateTime createdAt) {
  return OrderEntity(
    id: id,
    customerId: 'customer-1',
    items: const [],
    totalAmount: 100,
    status: status,
    paymentMethod: 'Cash on delivery',
    deliveryAddress: 'Kathmandu',
    createdAt: createdAt,
  );
}
