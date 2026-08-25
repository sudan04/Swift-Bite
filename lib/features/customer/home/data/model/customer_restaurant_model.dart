import 'package:swift_bite/features/customer/home/domain/entities/customer_restaurant_entity.dart';

class CustomerRestaurantModel extends CustomerRestaurantEntity {
  const CustomerRestaurantModel({
    required super.id,
    required super.name,
    required super.cuisineType,
    super.photoUrl,
    required super.address,
    super.deliveryFee,
    super.minOrderAmount,
  });

  factory CustomerRestaurantModel.fromJson(
    String id,
    Map<String, dynamic> json,
  ) {
    return CustomerRestaurantModel(
      id: id,
      name: json['name'] as String,
      cuisineType: json['cuisineType'] as String,
      photoUrl: json['photoUrl'] as String?,
      address: json['address'] as String? ?? '',
      deliveryFee: (json['deliveryFee'] as num?)?.toDouble(),
      minOrderAmount: (json['minOrderAmount'] as num?)?.toDouble(),
    );
  }
}
