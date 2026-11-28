import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/customer/orders/domain/entities/order_submission_entity.dart';
import 'package:swift_bite/features/customer/orders/domain/repositories/order_repository.dart';

class PlaceOrder {
  final OrderRepository repository;

  const PlaceOrder({required this.repository});

  Future<Either<Failure, void>> call(OrderSubmissionEntity order) {
    return repository.placeOrder(order);
  }
}
