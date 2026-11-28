import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/admin/menu/domain/repository/restaurant_menu_repository.dart';

class UpdateMenuItemUseCase {
  final RestaurantMenuRepository repository;
  UpdateMenuItemUseCase(this.repository);

  Future<Either<Failure, void>> call(UpdateMenuItemParams params) {
    return repository.updateMenuItem(
      restaurantId: params.restaurantId,
      item: params.item,
      photo: params.photo,
    );
  }
}

class UpdateMenuItemParams extends Equatable {
  final String restaurantId;
  final MenuItemEntity item;
  final File? photo;

  const UpdateMenuItemParams({
    required this.restaurantId,
    required this.item,
    this.photo,
  });

  @override
  List<Object?> get props => [restaurantId, item, photo];
}
