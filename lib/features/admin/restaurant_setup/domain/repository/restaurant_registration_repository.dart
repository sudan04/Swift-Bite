import 'dart:io';

import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/entities/restaurant_entity.dart';

abstract class RestaurantRegistrationRepository {
  Future<Either<Failure, RestaurantEntity?>> getRestaurant();

  Future<Either<Failure, void>> registerRestaurant({
    required RestaurantEntity restaurant,
    File? photo,
  });
}
