import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'restaurant_dashboard_data_event.dart';
part 'restaurant_dashboard_data_state.dart';

class RestaurantDashboardDataBloc extends Bloc<RestaurantDashboardDataEvent, RestaurantDashboardDataState> {
  RestaurantDashboardDataBloc() : super(RestaurantDashboardDataInitial()) {
    on<RestaurantDashboardDataEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
