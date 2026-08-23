import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/restaurant/domain/repository/restaurant_menu_repository.dart';

class WatchMenuItemsUseCase {
  final RestaurantMenuRepository repository;
  WatchMenuItemsUseCase(this.repository);

  Stream<Either<Failure, List<MenuItemEntity>>> call(String restaurantId) {
    return repository.watchMenuItems(restaurantId);
  }
}
