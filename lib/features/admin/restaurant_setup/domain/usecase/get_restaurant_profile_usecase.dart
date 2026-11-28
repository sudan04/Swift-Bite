
import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/entities/restauran_profile_entity.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/repository/restaurant_profile_repository.dart';

class GetRestaurantProfileUseCase {
  final RestaurantProfileRepository repository;
  GetRestaurantProfileUseCase(this.repository);

  Future<Either<Failure, RestaurantProfileEntity>> call(
    GetRestaurantProfileParams params,
  ) {
    return repository.getRestaurantProfile(
      restaurantId: params.restaurantId,
      ownerEmail: params.ownerEmail,
    );
  }
}

class GetRestaurantProfileParams extends Equatable {
  final String restaurantId;
  final String? ownerEmail;

  const GetRestaurantProfileParams({
    required this.restaurantId,
    this.ownerEmail,
  });

  @override
  List<Object?> get props => [restaurantId, ownerEmail];
}