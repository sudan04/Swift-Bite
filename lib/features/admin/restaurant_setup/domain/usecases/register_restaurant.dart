import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/core/usecase/usecase.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/entities/restaurant_entity.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/repository/restaurant_registration_repository.dart';

class GetRestaurantSetup implements Usecase<RestaurantEntity?, NoParams> {
  final RestaurantRegistrationRepository repository;

  GetRestaurantSetup({required this.repository});

  @override
  Future<Either<Failure, RestaurantEntity?>> call(NoParams params) {
    return repository.getRestaurant();
  }
}

class RegisterRestaurant implements Usecase<void, RegisterRestaurantParams> {
  final RestaurantRegistrationRepository repository;
  RegisterRestaurant({required this.repository});

  @override
  Future<Either<Failure, void>> call(RegisterRestaurantParams params) {
    return repository.registerRestaurant(
      restaurant: params.restaurant,
      photo: params.photo,
    );
  }
}

class RegisterRestaurantParams extends Equatable {
  final RestaurantEntity restaurant;
  final File? photo;
  const RegisterRestaurantParams({required this.restaurant, this.photo});

  @override
  List<Object?> get props => [restaurant, photo];
}
