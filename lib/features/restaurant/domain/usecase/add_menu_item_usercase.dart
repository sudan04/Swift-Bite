import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/restaurant/domain/repository/restaurant_menu_repository.dart';

class AddMenuItemUseCase {
  final RestaurantMenuRepository repository;
  AddMenuItemUseCase(this.repository);

  Future<Either<Failure, String>> call(AddMenuItemParams params) {
    return repository.addMenuItem(
      restaurantId: params.restaurantId,
      item: params.item,
      photo: params.photo,
    );
  }
}

class AddMenuItemParams extends Equatable {
  final String restaurantId;
  final MenuItemEntity item;
  final File? photo;

  const AddMenuItemParams({
    required this.restaurantId,
    required this.item,
    this.photo,
  });

  @override
  List<Object?> get props => [restaurantId, item, photo];
}
