import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/customer/home/domain/entities/customer_restaurant_entity.dart';
import 'package:swift_bite/features/customer/home/domain/repository/customer_restaurant_repository.dart';

class GetAllRestaurantsUseCase {
  final CustomerRestaurantRepository repository;
  GetAllRestaurantsUseCase(this.repository);

  Future<Either<Failure, List<CustomerRestaurantEntity>>> call() {
    return repository.getAllRestaurants();
  }
}
