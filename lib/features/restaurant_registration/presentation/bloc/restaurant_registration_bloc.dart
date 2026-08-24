import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/services/SharedPrefsService.dart';
import 'package:swift_bite/features/restaurant_registration/data/models/restaurant_model.dart';
import 'package:swift_bite/features/restaurant_registration/domain/usecases/register_restaurant.dart';

part 'restaurant_registration_event.dart';
part 'restaurant_registration_state.dart';

class RestaurantRegistrationSubmitBloc
    extends
        Bloc<
          RestaurantRegistrationSubmitEvent,
          RestaurantRegistrationSubmitState
        > {
  final RegisterRestaurant useCase;

  RestaurantRegistrationSubmitBloc({required this.useCase})
    : super(const RestaurantRegistrationSubmitInitial()) {
    on<RestaurantRegistrationSubmitted>(_onSubmitted);
  }

  Future<void> _onSubmitted(
    RestaurantRegistrationSubmitted event,
    Emitter<RestaurantRegistrationSubmitState> emit,
  ) async {
    print("restaurant submitted");
    emit(const RestaurantRegistrationSubmitLoading());

    final restaurant = RestaurantModel.fromFormState(
      userId: event.userId,
      state: event.formState,
    );

    final result = await useCase(
      RegisterRestaurantParams(
        restaurant: restaurant,
        photo: event.formState.restaurantPhoto,
      ),
    );

    result.fold(
      (failure) => emit(RestaurantRegistrationSubmitFailure(failure.message)),
      (_) {
        SharedPrefsService.setRestaurantRegistered(true);
        emit(const RestaurantRegistrationSubmitSuccess());
      },
    );
  }
}
