part of 'restaurant_registration_bloc.dart';

sealed class RestaurantRegistrationSubmitEvent {
  const RestaurantRegistrationSubmitEvent();
}

class RestaurantRegistrationSubmitted
    extends RestaurantRegistrationSubmitEvent {
  final String userId;
  final RestaurantRegistrationFormState formState;

  const RestaurantRegistrationSubmitted({
    required this.userId,
    required this.formState,
  });
}
