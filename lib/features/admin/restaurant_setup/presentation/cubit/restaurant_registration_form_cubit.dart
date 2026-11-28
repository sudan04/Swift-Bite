import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/entities/restaurant_entity.dart';

part 'restaurant_registration_form_state.dart';

class RestaurantRegistrationFormCubit
    extends Cubit<RestaurantRegistrationFormState> {
  RestaurantRegistrationFormCubit()
    : super(const RestaurantRegistrationFormState());

  void goToStep(int step) => emit(state.copyWith(currentStep: step));
  void nextStep() => emit(state.copyWith(currentStep: state.currentStep + 1));
  void previousStep() =>
      emit(state.copyWith(currentStep: state.currentStep - 1));

  // Step 1: Basic Info
  void updateRestaurantPhoto(File file) =>
      emit(state.copyWith(restaurantPhoto: file));

  void updateRestaurantName(String value) =>
      emit(state.copyWith(restaurantName: value));

  void updateCuisineType(String value) =>
      emit(state.copyWith(cuisineType: value));

  void updateDescription(String value) =>
      emit(state.copyWith(description: value));

  void updatePhoneNumber(String value) {
    emit(state.copyWith(phoneNumber: value));
  }

  void loadRestaurant(RestaurantEntity restaurant) {
    TimeOfDay? parseTime(String? value) {
      if (value == null || !value.contains(':')) return null;
      final parts = value.split(':');
      final hour = int.tryParse(parts[0]);
      final minute = int.tryParse(parts[1]);
      if (hour == null || minute == null) return null;
      return TimeOfDay(hour: hour, minute: minute);
    }

    emit(
      state.copyWith(
        existingPhotoUrl: restaurant.photoUrl,
        restaurantName: restaurant.name,
        cuisineType: restaurant.cuisineType,
        description: restaurant.description,
        phoneNumber: restaurant.phoneNumber,
        latitude: restaurant.latitude,
        longitude: restaurant.longitude,
        fullAddress: restaurant.address,
        deliveryRadiusKm: restaurant.deliveryRadiusKm,
        openingTime: parseTime(restaurant.openingTime),
        closingTime: parseTime(restaurant.closingTime),
        minOrderAmount: restaurant.minOrderAmount,
        deliveryFee: restaurant.deliveryFee,
        avgPreparationTimeMinutes: restaurant.avgPreparationTimeMinutes,
        paymentMethods: restaurant.paymentMethods.isEmpty
            ? state.paymentMethods
            : restaurant.paymentMethods,
        bankAccountNumber: restaurant.bankAccountNumber,
      ),
    );
  }

  // Step 2: Restaurant Location
  void updatePinLocation(double lat, double lng) =>
      emit(state.copyWith(latitude: lat, longitude: lng));

  void updateFullAddress(String value) =>
      emit(state.copyWith(fullAddress: value));

  void updateDeliveryRadius(double value) =>
      emit(state.copyWith(deliveryRadiusKm: value));

  void updateOpeningTime(TimeOfDay value) =>
      emit(state.copyWith(openingTime: value));

  void updateClosingTime(TimeOfDay value) =>
      emit(state.copyWith(closingTime: value));

  void updateMinOrderAmount(double value) =>
      emit(state.copyWith(minOrderAmount: value));

  //Step 3: Delivery Setup
  void updateDeliveryFee(double value) =>
      emit(state.copyWith(deliveryFee: value));

  void updateAvgPreparationTime(int minutes) =>
      emit(state.copyWith(avgPreparationTimeMinutes: minutes));

  void togglePayment(String method) {
    final updated = Map<String, bool>.from(state.paymentMethods);
    updated[method] = !(updated[method] ?? false);
    emit(state.copyWith(paymentMethods: updated));
  }

  void updateBankAccountNumber(String value) =>
      emit(state.copyWith(bankAccountNumber: value));

  // Step validation
  bool isStepValid(int step) {
    switch (step) {
      case 1:
        return state.restaurantName.isNotEmpty &&
            state.cuisineType.isNotEmpty &&
            state.phoneNumber.isNotEmpty;
      case 2:
        return state.fullAddress.isNotEmpty &&
            state.deliveryRadiusKm != null &&
            state.minOrderAmount != null;
      case 3:
        return state.deliveryFee != null &&
            state.paymentMethods.values.any((v) => v);
      default:
        return false;
    }
  }

  void reset() => emit(const RestaurantRegistrationFormState());
}
