part of 'restaurant_profile_bloc.dart';

sealed class RestaurantProfileState {
  const RestaurantProfileState();
}

class RestaurantProfileInitial extends RestaurantProfileState {
  const RestaurantProfileInitial();
}

class RestaurantProfileLoading extends RestaurantProfileState {
  const RestaurantProfileLoading();
}

class RestaurantProfileLoaded extends RestaurantProfileState {
  final RestaurantProfileEntity profile;
  const RestaurantProfileLoaded(this.profile);
}

class RestaurantProfileError extends RestaurantProfileState {
  final String message;
  const RestaurantProfileError(this.message);
}