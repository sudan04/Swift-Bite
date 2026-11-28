import 'package:swift_bite/features/admin/restaurant_setup/domain/entities/restauran_profile_entity.dart';

class RestaurantProfileModel extends RestaurantProfileEntity {
  const RestaurantProfileModel({
    required super.id,
    required super.name,
    required super.cuisineType,
    super.photoUrl,
    required super.phone,
    required super.address,
    super.ownerEmail,
  });

  factory RestaurantProfileModel.fromJson(
    String id,
    Map<String, dynamic> json, {
    String? ownerEmail,
  }) {
    return RestaurantProfileModel(
      id: id,
      name: json['name'] as String,
      cuisineType:
          json['cuisine'] as String? ?? json['cuisineType'] as String? ?? '',
      photoUrl: json['photoUrl'] as String?,
      phone: json['phone'] as String? ?? json['phoneNumber'] as String? ?? '',
      address: json['address'] as String? ?? '',
      ownerEmail: ownerEmail,
    );
  }
}
