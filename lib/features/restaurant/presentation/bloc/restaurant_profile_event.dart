part of 'restaurant_profile_bloc.dart';

sealed class RestaurantProfileEvent {
  const RestaurantProfileEvent();
}

class RestaurantProfileStarted extends RestaurantProfileEvent {
  final String restaurantId;
  final String? ownerEmail;
  const RestaurantProfileStarted({required this.restaurantId, this.ownerEmail});
}