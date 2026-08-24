import 'package:equatable/equatable.dart';

class CustomerRestaurantEntity extends Equatable {
  final String id;
  final String name;
  final String cuisineType;
  final String? photoUrl;
  final String address;
  final double? deliveryFee;
  final double? minOrderAmount;

  const CustomerRestaurantEntity({
    required this.id,
    required this.name,
    required this.cuisineType,
    this.photoUrl,
    required this.address,
    this.deliveryFee,
    this.minOrderAmount,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        cuisineType,
        photoUrl,
        address,
        deliveryFee,
        minOrderAmount,
      ];
}