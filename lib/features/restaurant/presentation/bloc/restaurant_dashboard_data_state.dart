part of 'restaurant_dashboard_data_bloc.dart';

sealed class RestaurantDashboardDataState extends Equatable {
  const RestaurantDashboardDataState();
  
  @override
  List<Object> get props => [];
}

final class RestaurantDashboardDataInitial extends RestaurantDashboardDataState {}
