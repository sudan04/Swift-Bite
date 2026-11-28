import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/admin/restaurant_setup/data/data_sources/restaurant_profile_remote_data_source.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/entities/restauran_profile_entity.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/repository/restaurant_profile_repository.dart';

class RestaurantProfileRepositoryImpl implements RestaurantProfileRepository {
  final RestaurantProfileRemoteDataSource dataSource;

  RestaurantProfileRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, RestaurantProfileEntity>> getRestaurantProfile({
    required String restaurantId,
    String? ownerEmail,
  }) async {
    try {
      final profile = await dataSource.getRestaurantProfile(
        restaurantId: restaurantId,
        ownerEmail: ownerEmail,
      );

      return Right(profile);
    } on ServerException catch (e) {
      return Left(Failure(e.message));
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}
