part of 'customer_home_bloc.dart';

sealed class CustomerHomeState {
  const CustomerHomeState();
}

class CustomerHomeInitial extends CustomerHomeState {
  const CustomerHomeInitial();
}

class CustomerHomeLoading extends CustomerHomeState {
  const CustomerHomeLoading();
}

class CustomerHomeLoaded extends CustomerHomeState {
  final List<CustomerRestaurantEntity> restaurants;
  const CustomerHomeLoaded(this.restaurants);
}

class CustomerHomeError extends CustomerHomeState {
  final String message;
  const CustomerHomeError(this.message);
}
