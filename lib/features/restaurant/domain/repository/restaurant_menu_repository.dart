import 'dart:io';

import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/core/error/failure.dart';


abstract class RestaurantMenuRepository {
  Future<Either<Failure, String>> addMenuItem({
    required String restaurantId,
    required MenuItemEntity item,
    File? photo,
  });

  Future<Either<Failure, List<MenuItemEntity>>> getAllMenuItems(
    String restaurantId,
  );

  Stream<Either<Failure, List<MenuItemEntity>>> watchMenuItems(
    String restaurantId,
  );

  Future<Either<Failure, void>> updateMenuItem({
    required String restaurantId,
    required MenuItemEntity item,
    File? photo,
  });

  Future<Either<Failure, void>> updateMenuItemAvailability({
    required String restaurantId,
    required String itemId,
    required bool isAvailable,
  });

  Future<Either<Failure, void>> deleteMenuItemById({
    required String restaurantId,
    required String itemId,
  });
}