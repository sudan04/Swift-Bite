import 'package:equatable/equatable.dart';

class RestaurantProfileEntity extends Equatable {
  final String id;
  final String name;
  final String cuisineType;
  final String? photoUrl;
  final String phone;
  final String address;
  final String? ownerEmail;

  const RestaurantProfileEntity({
    required this.id,
    required this.name,
    required this.cuisineType,
    this.photoUrl,
    required this.phone,
    required this.address,
    this.ownerEmail,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    cuisineType,
    photoUrl,
    phone,
    address,
    ownerEmail,
  ];
}
