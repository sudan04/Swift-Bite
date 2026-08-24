import 'package:equatable/equatable.dart';

class RestaurantProfileEntity extends Equatable {
  final String id; 
  final String name;
  final String cuisineType;
  final String? photoUrl;
  final String phoneNumber;
  final String address;
  final String? ownerEmail;

  const RestaurantProfileEntity({
    required this.id,
    required this.name,
    required this.cuisineType,
    this.photoUrl,
    required this.phoneNumber,
    required this.address,
    this.ownerEmail,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    cuisineType,
    photoUrl,
    phoneNumber,
    address,
    ownerEmail,
  ];
}
