import 'package:flutter_test/flutter_test.dart';
import 'package:swift_bite/core/common/models/order_status.dart';

void main() {
  test('admin status actions progress orders through the lifecycle', () {
    expect(
      OrderStatus.nextAdminStatus(OrderStatus.placed),
      OrderStatus.preparing,
    );
    expect(
      OrderStatus.nextAdminStatus(OrderStatus.preparing),
      OrderStatus.ready,
    );
    expect(
      OrderStatus.nextAdminStatus(OrderStatus.ready),
      OrderStatus.outForDelivery,
    );
    expect(
      OrderStatus.nextAdminStatus(OrderStatus.outForDelivery),
      OrderStatus.delivered,
    );
    expect(OrderStatus.nextAdminStatus(OrderStatus.delivered), isNull);
  });

  test('only unfinished orders are current orders', () {
    expect(OrderStatus.isActive(OrderStatus.placed), isTrue);
    expect(OrderStatus.isActive(OrderStatus.preparing), isTrue);
    expect(OrderStatus.isActive(OrderStatus.delivered), isFalse);
    expect(OrderStatus.isActive(OrderStatus.cancelled), isFalse);
  });

  test('status labels are customer-facing', () {
    expect(OrderStatus.labelFor(OrderStatus.preparing), 'Preparing');
    expect(
      OrderStatus.labelFor(OrderStatus.outForDelivery),
      'Out for delivery',
    );
  });
}
