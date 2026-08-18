part of 'restaurant_registration_bloc.dart';

sealed class RestaurantRegistrationSubmitState {
  const RestaurantRegistrationSubmitState();
}

class RestaurantRegistrationSubmitInitial
    extends RestaurantRegistrationSubmitState {
  const RestaurantRegistrationSubmitInitial();
}

class RestaurantRegistrationSubmitLoading
    extends RestaurantRegistrationSubmitState {
  const RestaurantRegistrationSubmitLoading();
}

class RestaurantRegistrationSubmitSuccess
    extends RestaurantRegistrationSubmitState {
  const RestaurantRegistrationSubmitSuccess();
}

class RestaurantRegistrationSubmitFailure
    extends RestaurantRegistrationSubmitState {
  final String message;
  const RestaurantRegistrationSubmitFailure(this.message);
}

