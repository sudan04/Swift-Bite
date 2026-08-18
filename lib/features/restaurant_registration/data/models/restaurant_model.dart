import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:swift_bite/features/restaurant_registration/domain/entities/restaurant_entity.dart';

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

  /// Builds the entity straight from RestaurantRegistrationFormState + the
  /// current Firebase user. Call this from wherever you dispatch submit —
  /// keeps the form cubit decoupled from the domain layer.
  static RestaurantEntity fromFormState({
    required String userId,
    required dynamic state, // RestaurantRegistrationFormState
  }) {
    String? fmt(TimeOfDay? t) => t == null
        ? null
        : '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

    return RestaurantEntity(
      id: userId,
      ownerId: userId,
      name: state.restaurantName,
      cuisineType: state.cuisineType,
      description: state.description,
      phoneNumber: state.phoneNumber,
      latitude: state.latitude,
      longitude: state.longitude,
      address: state.fullAddress,
      deliveryRadiusKm: state.deliveryRadiusKm,
      openingTime: fmt(state.openingTime),
      closingTime: fmt(state.closingTime),
      minOrderAmount: state.minOrderAmount,
      deliveryFee: state.deliveryFee,
      avgPreparationTimeMinutes: state.avgPreparationTimeMinutes,
      paymentMethods: state.paymentMethods,
      bankAccountNumber: state.bankAccountNumber,
    );
  }

  Map<String, dynamic> toJson() => {
    'ownerId': ownerId,
    'name': name,
    'cuisineType': cuisineType,
    'description': description,
    'phoneNumber': phoneNumber,
    'photoUrl': photoUrl,
    'latitude': latitude,
    'longitude': longitude,
    'address': address,
    'deliveryRadiusKm': deliveryRadiusKm,
    'openingTime': openingTime,
    'closingTime': closingTime,
    'minOrderAmount': minOrderAmount,
    'deliveryFee': deliveryFee,
    'avgPreparationTimeMinutes': avgPreparationTimeMinutes,
    'paymentMethods': paymentMethods,
    'bankAccountNumber': bankAccountNumber,
    'createdAt': FieldValue.serverTimestamp(),
  };

  factory RestaurantModel.fromJson(String id, Map<String, dynamic> json) {
    return RestaurantModel(
      id: id,
      ownerId: json['ownerId'] as String,
      name: json['name'] as String,
      cuisineType: json['cuisineType'] as String,
      description: json['description'] as String? ?? '',
      phoneNumber: json['phoneNumber'] as String,
      photoUrl: json['photoUrl'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      address: json['address'] as String,
      deliveryRadiusKm: (json['deliveryRadiusKm'] as num?)?.toDouble(),
      openingTime: json['openingTime'] as String?,
      closingTime: json['closingTime'] as String?,
      minOrderAmount: (json['minOrderAmount'] as num?)?.toDouble(),
      deliveryFee: (json['deliveryFee'] as num?)?.toDouble(),
      avgPreparationTimeMinutes: json['avgPreparationTimeMinutes'] as int?,
      paymentMethods: Map<String, bool>.from(json['paymentMethods'] as Map),
      bankAccountNumber: json['bankAccountNumber'] as String? ?? '',
    );
  }
}
