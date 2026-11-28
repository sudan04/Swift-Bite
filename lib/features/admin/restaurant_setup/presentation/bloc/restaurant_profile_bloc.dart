import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/entities/restauran_profile_entity.dart';
import 'package:swift_bite/features/admin/restaurant_setup/domain/usecase/get_restaurant_profile_usecase.dart';

part 'restaurant_profile_event.dart';
part 'restaurant_profile_state.dart';

class RestaurantProfileBloc
    extends Bloc<RestaurantProfileEvent, RestaurantProfileState> {
  final GetRestaurantProfileUseCase getRestaurantProfile;

  RestaurantProfileBloc({required this.getRestaurantProfile})
    : super(const RestaurantProfileInitial()) {
    on<RestaurantProfileStarted>(_onStarted);
  }

  Future<void> _onStarted(
    RestaurantProfileStarted event,
    Emitter<RestaurantProfileState> emit,
  ) async {
    emit(const RestaurantProfileLoading());

    final result = await getRestaurantProfile(
      GetRestaurantProfileParams(
        restaurantId: event.restaurantId,
        ownerEmail: event.ownerEmail,
      ),
    );

    result.fold(
      (failure) => emit(RestaurantProfileError(failure.message)),
      (profile) => emit(RestaurantProfileLoaded(profile)),
    );
  }
}
