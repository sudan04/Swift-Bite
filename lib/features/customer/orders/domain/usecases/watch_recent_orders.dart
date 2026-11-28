import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/features/customer/orders/domain/repositories/order_repository.dart';

class WatchRecentOrders {
  final OrderRepository repository;

  const WatchRecentOrders({required this.repository});

  Stream<List<OrderEntity>> call({required DateTime since}) =>
      repository.watchRecentOrders(since: since);
}
