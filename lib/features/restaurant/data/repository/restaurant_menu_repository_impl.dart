import 'dart:io';

import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/restaurant/data/data_sources/restaurant_menu_remote_data_source.dart';
import 'package:swift_bite/features/restaurant/data/models/menu_item_model.dart';
import 'package:swift_bite/features/restaurant/domain/repository/restaurant_menu_repository.dart';

class RestaurantMenuRepositoryImpl implements RestaurantMenuRepository {
  final RestaurantMenuRemoteDataSource dataSource;

  RestaurantMenuRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, String>> addMenuItem({
    required String restaurantId,
    required MenuItemEntity item,
    File? photo,
  }) async {
    try {
      String imageUrl = "";
      if (photo != null) {
        imageUrl = await dataSource.uploadMenuItemPhoto(photo);
      }

      final model = MenuItemModel(
        name: item.name,
        image: imageUrl,
        category: item.category,
        isAvailable: item.isAvailable,
        isVeg: item.isVeg,
        price: item.price,
      );

      final id = await dataSource.addMenuItem(
        restaurantId: restaurantId,
        item: model,
      );
      return Right(id);
    } on ServerException catch (e) {
      return Left(Failure(e.message));
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MenuItemEntity>>> getAllMenuItems(
    String restaurantId,
  ) async {
    try {
      final items = await dataSource.getAllMenuItems(restaurantId);
      return Right(items);
    } on ServerException catch (e) {
      return Left(Failure(e.message));
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<MenuItemEntity>>> watchMenuItems(
    String restaurantId,
  ) {
    return dataSource
        .watchMenuItems(restaurantId)
        .map<Either<Failure, List<MenuItemEntity>>>((items) => Right(items))
        .handleError((error) {
          return Left<Failure, List<MenuItemEntity>>(Failure(error.toString()));
        });
  }

  @override
  Future<Either<Failure, void>> updateMenuItem({
    required String restaurantId,
    required MenuItemEntity item,
    File? photo,
  }) async {
    try {
      String imageUrl = item.image ?? "";
      if (photo != null) {
        imageUrl = await dataSource.uploadMenuItemPhoto(photo);
      }

      final model = MenuItemModel(
        id: item.id,
        name: item.name,
        image: imageUrl,
        category: item.category,
        isAvailable: item.isAvailable,
        isVeg: item.isVeg,
        price: item.price,
        preparationTime: item.preparationTime,
        description: item.description,
      );

      await dataSource.updateMenuItem(restaurantId: restaurantId, item: model);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(Failure(e.message));
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateMenuItemAvailability({
    required String restaurantId,
    required String itemId,
    required bool isAvailable,
  }) async {
    try {
      await dataSource.updateMenuItemAvailability(
        restaurantId: restaurantId,
        itemId: itemId,
        isAvailable: isAvailable,
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(Failure(e.message));
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMenuItemById({
    required String restaurantId,
    required String itemId,
  }) async {
    try {
      await dataSource.deleteMenuItemById(
        restaurantId: restaurantId,
        itemId: itemId,
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(Failure(e.message));
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}
