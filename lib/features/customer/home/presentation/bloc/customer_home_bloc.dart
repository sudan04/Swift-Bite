import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/features/customer/home/domain/entities/customer_restaurant_entity.dart';
import 'package:swift_bite/features/customer/home/domain/usecases/get_all_restaurants_usecase.dart';

part 'customer_home_event.dart';
part 'customer_home_state.dart';

class CustomerHomeBloc extends Bloc<CustomerHomeEvent, CustomerHomeState> {
  final GetAllRestaurantsUseCase getAllRestaurants;

  CustomerHomeBloc({required this.getAllRestaurants})
    : super(const CustomerHomeInitial()) {
    on<CustomerHomeStarted>(_onStarted);
  }

  Future<void> _onStarted(
    CustomerHomeStarted event,
    Emitter<CustomerHomeState> emit,
  ) async {
    emit(const CustomerHomeLoading());

    final result = await getAllRestaurants();

    result.fold(
      (failure) => emit(CustomerHomeError(failure.message)),
      (restaurants) => emit(CustomerHomeLoaded(restaurants)),
    );
  }
}
