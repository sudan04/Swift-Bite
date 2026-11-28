import 'package:equatable/equatable.dart';

class RestaurantEntity extends Equatable {
  final String id;
  final String ownerId;
  final String name;
  final String cuisineType;
  final String description;
  final String phoneNumber;
  final String? photoUrl;
  final double? latitude;
  final double? longitude;
  final String address;
  final double? deliveryRadiusKm;
  final String? openingTime;
  final String? closingTime;
  final double? minOrderAmount;
  final double? deliveryFee;
  final int? avgPreparationTimeMinutes;
  final Map<String, bool> paymentMethods;
  final String bankAccountNumber;

  const RestaurantEntity({
    required this.id,
    required this.ownerId,
    required this.name,
    required this.cuisineType,
    required this.description,
    required this.phoneNumber,
    this.photoUrl,
    this.latitude,
    this.longitude,
    required this.address,
    this.deliveryRadiusKm,
    this.openingTime,
    this.closingTime,
    this.minOrderAmount,
    this.deliveryFee,
    this.avgPreparationTimeMinutes,
    required this.paymentMethods,
    required this.bankAccountNumber,
  });

  RestaurantEntity copyWith({String? photoUrl}) {
    return RestaurantEntity(
      id: id,
      ownerId: ownerId,
      name: name,
      cuisineType: cuisineType,
      description: description,
      phoneNumber: phoneNumber,
      photoUrl: photoUrl ?? this.photoUrl,
      latitude: latitude,
      longitude: longitude,
      address: address,
      deliveryRadiusKm: deliveryRadiusKm,
      openingTime: openingTime,
      closingTime: closingTime,
      minOrderAmount: minOrderAmount,
      deliveryFee: deliveryFee,
      avgPreparationTimeMinutes: avgPreparationTimeMinutes,
      paymentMethods: paymentMethods,
      bankAccountNumber: bankAccountNumber,
    );
  }

  @override
  List<Object?> get props => [
    id,
    ownerId,
    name,
    cuisineType,
    description,
    phoneNumber,
    photoUrl,
    latitude,
    longitude,
    address,
    deliveryRadiusKm,
    openingTime,
    closingTime,
    minOrderAmount,
    deliveryFee,
    avgPreparationTimeMinutes,
    paymentMethods,
  ];
}
