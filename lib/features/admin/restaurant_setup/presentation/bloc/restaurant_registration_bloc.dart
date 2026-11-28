import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/services/SharedPrefsService.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/entities/restaurant_entity.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/usecases/register_restaurant.dart';
import 'package:swift_bite/features/admin/restaurant_setup/presentation/cubit/restaurant_registration_form_cubit.dart';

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

    final formState = event.formState;
    final restaurant = RestaurantEntity(
      id: 'main',
      ownerId: event.userId,
      name: formState.restaurantName,
      cuisineType: formState.cuisineType,
      description: formState.description,
      phoneNumber: formState.phoneNumber,
      photoUrl: formState.existingPhotoUrl,
      latitude: formState.latitude,
      longitude: formState.longitude,
      address: formState.fullAddress,
      deliveryRadiusKm: formState.deliveryRadiusKm,
      openingTime: _formatTime(formState.openingTime),
      closingTime: _formatTime(formState.closingTime),
      minOrderAmount: formState.minOrderAmount,
      deliveryFee: formState.deliveryFee,
      avgPreparationTimeMinutes: formState.avgPreparationTimeMinutes,
      paymentMethods: formState.paymentMethods,
      bankAccountNumber: formState.bankAccountNumber,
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

  String? _formatTime(TimeOfDay? time) {
    if (time == null) return null;
    return '${time.hour.toString().padLeft(2, '0')}:'
        '${time.minute.toString().padLeft(2, '0')}';
  }
}
