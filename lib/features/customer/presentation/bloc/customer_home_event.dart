part of 'customer_home_bloc.dart';

sealed class CustomerHomeEvent {
  const CustomerHomeEvent();
}

class CustomerHomeStarted extends CustomerHomeEvent {
  const CustomerHomeStarted();
}