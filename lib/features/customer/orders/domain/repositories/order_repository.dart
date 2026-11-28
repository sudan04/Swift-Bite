import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/customer/orders/domain/entities/order_submission_entity.dart';

abstract interface class OrderRepository {
  Future<Either<Failure, void>> placeOrder(OrderSubmissionEntity order);
  Stream<List<OrderEntity>> watchCustomerOrders({
    required String customerId,
    required DateTime since,
  });
  Stream<List<OrderEntity>> watchRecentOrders({required DateTime since});
  Future<Either<Failure, void>> updateOrderStatus({
    required String orderId,
    required String status,
  });
}
