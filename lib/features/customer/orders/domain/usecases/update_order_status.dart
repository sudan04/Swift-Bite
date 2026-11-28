import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/customer/orders/domain/repositories/order_repository.dart';

class UpdateOrderStatus {
  final OrderRepository repository;

  const UpdateOrderStatus({required this.repository});

  Future<Either<Failure, void>> call({
    required String orderId,
    required String status,
  }) => repository.updateOrderStatus(orderId: orderId, status: status);
}
