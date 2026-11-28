part of 'restaurant_registration_form_cubit.dart';

class RestaurantRegistrationFormState {
  final int currentStep;

  // Step 1: Basic Info
  final File? restaurantPhoto;
  final String? existingPhotoUrl;
  final String restaurantName;
  final String cuisineType;
  final String description;
  final String phoneNumber;

  // Step 2: Restaurant Location
  final double? latitude;
  final double? longitude;
  final String fullAddress;
  final double? deliveryRadiusKm;
  final TimeOfDay? openingTime;
  final TimeOfDay? closingTime;
  final double? minOrderAmount;

  // Step 3: Delivery Setup
  final double? deliveryFee;
  final int? avgPreparationTimeMinutes;
  final Map<String, bool> paymentMethods;
  final String bankAccountNumber;

  const RestaurantRegistrationFormState({
    this.currentStep = 1,
    this.restaurantPhoto,
    this.existingPhotoUrl,
    this.restaurantName = '',
    this.cuisineType = '',
    this.description = '',
    this.phoneNumber = '',
    this.latitude,
    this.longitude,
    this.fullAddress = '',
    this.deliveryRadiusKm,
    this.openingTime = const TimeOfDay(hour: 10, minute: 0),
    this.closingTime = const TimeOfDay(hour: 22, minute: 0),
    this.minOrderAmount,
    this.deliveryFee,
    this.avgPreparationTimeMinutes,
    this.paymentMethods = const {
      'Khalti': true,
      'eSewa': true,
      'Cash on delivery': true,
    },
    this.bankAccountNumber = '',
  });

  RestaurantRegistrationFormState copyWith({
    int? currentStep,
    File? restaurantPhoto,
    String? existingPhotoUrl,
    String? restaurantName,
    String? cuisineType,
    String? description,
    String? phoneNumber,
    double? latitude,
    double? longitude,
    String? fullAddress,
    double? deliveryRadiusKm,
    TimeOfDay? openingTime,
    TimeOfDay? closingTime,
    double? minOrderAmount,
    double? deliveryFee,
    int? avgPreparationTimeMinutes,
    Map<String, bool>? paymentMethods,
    String? bankAccountNumber,
  }) {
    return RestaurantRegistrationFormState(
      currentStep: currentStep ?? this.currentStep,
      restaurantPhoto: restaurantPhoto ?? this.restaurantPhoto,
      existingPhotoUrl: existingPhotoUrl ?? this.existingPhotoUrl,
      restaurantName: restaurantName ?? this.restaurantName,
      cuisineType: cuisineType ?? this.cuisineType,
      description: description ?? this.description,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      fullAddress: fullAddress ?? this.fullAddress,
      deliveryRadiusKm: deliveryRadiusKm ?? this.deliveryRadiusKm,
      openingTime: openingTime ?? this.openingTime,
      closingTime: closingTime ?? this.closingTime,
      minOrderAmount: minOrderAmount ?? this.minOrderAmount,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      avgPreparationTimeMinutes:
          avgPreparationTimeMinutes ?? this.avgPreparationTimeMinutes,
      paymentMethods: paymentMethods ?? this.paymentMethods,
      bankAccountNumber: bankAccountNumber ?? this.bankAccountNumber,
    );
  }
}
