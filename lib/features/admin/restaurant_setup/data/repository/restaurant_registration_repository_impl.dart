import 'dart:io';

import 'package:fpdart/fpdart.dart';
import 'package:swift_bite/core/error/exceptions/server_exception.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/admin/restaurant_setup/data/data_sources/restaurant_registration_remote_data_source.dart';
import 'package:swift_bite/features/admin/restaurant_setup/data/models/restaurant_model.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/entities/restaurant_entity.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/repository/restaurant_registration_repository.dart';

class RestaurantRegistrationRepositoryImpl
    implements RestaurantRegistrationRepository {
  final RestaurantRegistrationDataSource dataSource;

  RestaurantRegistrationRepositoryImpl({required this.dataSource});

  @override
  Future<Either<Failure, RestaurantEntity?>> getRestaurant() async {
    try {
      return Right(await dataSource.getRestaurant());
    } on ServerException catch (e) {
      return Left(Failure(e.message));
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> registerRestaurant({
    required RestaurantEntity restaurant,
    File? photo,
  }) async {
    try {
      String? photoUrl;
      if (photo != null) {
        photoUrl = await dataSource.uploadRestaurantPhoto(photo);
      }

      final model = RestaurantModel.fromEntity(
        photoUrl != null ? restaurant.copyWith(photoUrl: photoUrl) : restaurant,
      );

      await dataSource.registerRestaurant(model);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(Failure(e.message));
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }
}
