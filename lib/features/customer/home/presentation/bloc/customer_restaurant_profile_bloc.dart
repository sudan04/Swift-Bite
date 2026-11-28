import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/entities/restauran_profile_entity.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/usecase/get_restaurant_profile_usecase.dart';

sealed class CustomerRestaurantProfileEvent {
  const CustomerRestaurantProfileEvent();
}

class CustomerRestaurantProfileStarted extends CustomerRestaurantProfileEvent {
  final String restaurantId;

  const CustomerRestaurantProfileStarted({required this.restaurantId});
}

sealed class CustomerRestaurantProfileState {
  const CustomerRestaurantProfileState();
}

class CustomerRestaurantProfileInitial extends CustomerRestaurantProfileState {
  const CustomerRestaurantProfileInitial();
}

class CustomerRestaurantProfileLoading extends CustomerRestaurantProfileState {
  const CustomerRestaurantProfileLoading();
}

class CustomerRestaurantProfileLoaded extends CustomerRestaurantProfileState {
  final RestaurantProfileEntity profile;

  const CustomerRestaurantProfileLoaded(this.profile);
}

class CustomerRestaurantProfileError extends CustomerRestaurantProfileState {
  final String message;

  const CustomerRestaurantProfileError(this.message);
}

class CustomerRestaurantProfileBloc
    extends
        Bloc<CustomerRestaurantProfileEvent, CustomerRestaurantProfileState> {
  final GetRestaurantProfileUseCase getRestaurantProfile;

  CustomerRestaurantProfileBloc({required this.getRestaurantProfile})
    : super(const CustomerRestaurantProfileInitial()) {
    on<CustomerRestaurantProfileStarted>(_onStarted);
  }

  Future<void> _onStarted(
    CustomerRestaurantProfileStarted event,
    Emitter<CustomerRestaurantProfileState> emit,
  ) async {
    emit(const CustomerRestaurantProfileLoading());
    final result = await getRestaurantProfile(
      GetRestaurantProfileParams(restaurantId: event.restaurantId),
    );
    result.fold(
      (failure) => emit(CustomerRestaurantProfileError(failure.message)),
      (profile) => emit(CustomerRestaurantProfileLoaded(profile)),
    );
  }
}
