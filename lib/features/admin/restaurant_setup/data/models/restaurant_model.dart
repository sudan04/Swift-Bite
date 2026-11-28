import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/entities/restaurant_entity.dart';

class RestaurantModel extends RestaurantEntity {
  const RestaurantModel({
    required super.id,
    required super.ownerId,
    required super.name,
    required super.cuisineType,
    required super.description,
    required super.phoneNumber,
    super.photoUrl,
    super.latitude,
    super.longitude,
    required super.address,
    super.deliveryRadiusKm,
    super.openingTime,
    super.closingTime,
    super.minOrderAmount,
    super.deliveryFee,
    super.avgPreparationTimeMinutes,
    required super.paymentMethods,
    required super.bankAccountNumber,
  });

  factory RestaurantModel.fromEntity(RestaurantEntity entity) =>
      RestaurantModel(
        id: entity.id,
        ownerId: entity.ownerId,
        name: entity.name,
        cuisineType: entity.cuisineType,
        description: entity.description,
        phoneNumber: entity.phoneNumber,
        photoUrl: entity.photoUrl,
        latitude: entity.latitude,
        longitude: entity.longitude,
        address: entity.address,
        deliveryRadiusKm: entity.deliveryRadiusKm,
        openingTime: entity.openingTime,
        closingTime: entity.closingTime,
        minOrderAmount: entity.minOrderAmount,
        deliveryFee: entity.deliveryFee,
        avgPreparationTimeMinutes: entity.avgPreparationTimeMinutes,
        paymentMethods: entity.paymentMethods,
        bankAccountNumber: entity.bankAccountNumber,
      );

  Map<String, dynamic> toJson() => {
    'ownerId': ownerId,
    'name': name,
    'cuisine': cuisineType,
    'description': description,
    'phone': phoneNumber,
    'photoUrl': photoUrl,
    'lat': latitude,
    'lng': longitude,
    'address': address,
    'deliveryRadius': deliveryRadiusKm,
    'openTime': openingTime,
    'closeTime': closingTime,
    'minOrder': minOrderAmount,
    'deliveryFee': deliveryFee,
    'avgPrepTime': avgPreparationTimeMinutes,
    'paymentMethods': paymentMethods,
    'bankAccountNumber': bankAccountNumber,
    'updatedAt': FieldValue.serverTimestamp(),
  };

  factory RestaurantModel.fromJson(String id, Map<String, dynamic> json) {
    return RestaurantModel(
      id: id,
      ownerId: json['ownerId'] as String? ?? '',
      name: json['name'] as String? ?? '',
      cuisineType:
          json['cuisine'] as String? ?? json['cuisineType'] as String? ?? '',
      description: json['description'] as String? ?? '',
      phoneNumber:
          json['phone'] as String? ?? json['phoneNumber'] as String? ?? '',
      photoUrl: json['photoUrl'] as String?,
      latitude: (json['lat'] as num? ?? json['latitude'] as num?)?.toDouble(),
      longitude: (json['lng'] as num? ?? json['longitude'] as num?)?.toDouble(),
      address: json['address'] as String? ?? '',
      deliveryRadiusKm:
          (json['deliveryRadius'] as num? ?? json['deliveryRadiusKm'] as num?)
              ?.toDouble(),
      openingTime:
          json['openTime'] as String? ?? json['openingTime'] as String?,
      closingTime:
          json['closeTime'] as String? ?? json['closingTime'] as String?,
      minOrderAmount:
          (json['minOrder'] as num? ?? json['minOrderAmount'] as num?)
              ?.toDouble(),
      deliveryFee: (json['deliveryFee'] as num?)?.toDouble(),
      avgPreparationTimeMinutes:
          (json['avgPrepTime'] as num? ??
                  json['avgPreparationTimeMinutes'] as num?)
              ?.toInt(),
      paymentMethods: json['paymentMethods'] == null
          ? const {}
          : Map<String, bool>.from(json['paymentMethods'] as Map),
      bankAccountNumber: json['bankAccountNumber'] as String? ?? '',
    );
  }
}
