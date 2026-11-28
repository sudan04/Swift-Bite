import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/features/customer/orders/domain/repositories/order_repository.dart';

class WatchCustomerOrders {
  final OrderRepository repository;

  const WatchCustomerOrders({required this.repository});

  Stream<List<OrderEntity>> call({
    required String customerId,
    required DateTime since,
  }) => repository.watchCustomerOrders(customerId: customerId, since: since);
}
