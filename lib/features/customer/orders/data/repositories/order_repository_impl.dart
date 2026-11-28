import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/common/entities/order_entity.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/customer/orders/data/data_sources/order_remote_data_source.dart';
import 'package:swift_bite/features/customer/orders/data/models/order_model.dart';
import 'package:swift_bite/features/customer/orders/domain/entities/order_submission_entity.dart';
import 'package:swift_bite/features/customer/orders/domain/repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource remoteDataSource;

  const OrderRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, void>> placeOrder(OrderSubmissionEntity order) async {
    try {
      await remoteDataSource.createOrder(OrderModel(order: order));
      return const Right(null);
    } on ServerException catch (exception) {
      return Left(Failure(exception.message));
    } catch (exception) {
      return Left(Failure(exception.toString()));
    }
  }

  @override
  Stream<List<OrderEntity>> watchCustomerOrders({
    required String customerId,
    required DateTime since,
  }) => remoteDataSource.watchCustomerOrders(
    customerId: customerId,
    since: since,
  );

  @override
  Stream<List<OrderEntity>> watchRecentOrders({required DateTime since}) =>
      remoteDataSource.watchRecentOrders(since: since);

  @override
  Future<Either<Failure, void>> updateOrderStatus({
    required String orderId,
    required String status,
  }) async {
    try {
      await remoteDataSource.updateOrderStatus(
        orderId: orderId,
        status: status,
      );
      return const Right(null);
    } on ServerException catch (exception) {
      return Left(Failure(exception.message));
    } catch (exception) {
      return Left(Failure(exception.toString()));
    }
  }
}
