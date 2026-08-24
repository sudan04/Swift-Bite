import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/restaurant/domain/entities/restauran_profile_entity.dart';

abstract class RestaurantProfileRepository {
  Future<Either<Failure, RestaurantProfileEntity>> getRestaurantProfile({
    required String restaurantId,
    String? ownerEmail,
  });
}
