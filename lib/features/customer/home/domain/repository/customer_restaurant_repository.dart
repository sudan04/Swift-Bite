import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/customer/home/domain/entities/customer_restaurant_entity.dart';

abstract class CustomerRestaurantRepository {
  Future<Either<Failure, List<CustomerRestaurantEntity>>> getAllRestaurants();
}
