import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/admin/menu/domain/repository/restaurant_menu_repository.dart';

class DeleteMenuItemUseCase {
  final RestaurantMenuRepository repository;
  DeleteMenuItemUseCase(this.repository);

  Future<Either<Failure, void>> call(DeleteMenuItemParams params) {
    return repository.deleteMenuItemById(
      restaurantId: params.restaurantId,
      itemId: params.itemId,
    );
  }
}

class DeleteMenuItemParams extends Equatable {
  final String restaurantId;
  final String itemId;

  const DeleteMenuItemParams({
    required this.restaurantId,
    required this.itemId,
  });

  @override
  List<Object?> get props => [restaurantId, itemId];
}
