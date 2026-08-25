import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/customer/home/data/data_sources/customer_restaurant_remote_data_source.dart';
import 'package:swift_bite/features/customer/home/domain/entities/customer_restaurant_entity.dart';
import 'package:swift_bite/features/customer/home/domain/repository/customer_restaurant_repository.dart';

class CustomerRestaurantRepositoryImpl implements CustomerRestaurantRepository {
  final CustomerRestaurantRemoteDataSource dataSource;

  CustomerRestaurantRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, List<CustomerRestaurantEntity>>>
  getAllRestaurants() async {
    try {
      final restaurants = await dataSource.getAllRestaurants();
      return Right(restaurants);
    } on ServerException catch (e) {
      return Left(Failure(e.message));
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}
