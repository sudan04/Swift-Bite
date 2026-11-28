import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/entities/restauran_profile_entity.dart';

abstract class RestaurantProfileRepository {
  Future<Either<Failure, RestaurantProfileEntity>> getRestaurantProfile({
    required String restaurantId,
    String? ownerEmail,
  });
}
