import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/admin/menu/domain/repository/restaurant_menu_repository.dart';

class UpdateMenuItemAvailabilityUseCase {
  final RestaurantMenuRepository repository;
  UpdateMenuItemAvailabilityUseCase(this.repository);

  Future<Either<Failure, void>> call(UpdateMenuItemAvailabilityParams params) {
    return repository.updateMenuItemAvailability(
      restaurantId: params.restaurantId,
      itemId: params.itemId,
      isAvailable: params.isAvailable,
    );
  }
}

class UpdateMenuItemAvailabilityParams extends Equatable {
  final String restaurantId;
  final String itemId;
  final bool isAvailable;

  const UpdateMenuItemAvailabilityParams({
    required this.restaurantId,
    required this.itemId,
    required this.isAvailable,
  });

  @override
  List<Object?> get props => [restaurantId, itemId, isAvailable];
}
