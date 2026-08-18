import 'dart:io';

import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/restaurant_registration/domain/entities/restaurant_entity.dart';

abstract class RestaurantRegistrationRepository {
  Future<Either<Failure, void>> registerRestaurant({
    required RestaurantEntity restaurant,
    File? photo,
  });

}
