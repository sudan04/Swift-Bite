import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/features/customer/orders/domain/entities/order_submission_entity.dart';
import 'package:swift_bite/features/customer/orders/domain/usecases/place_order.dart';

sealed class OrderPlacementEvent {
  const OrderPlacementEvent();
}

class OrderPlacementRequested extends OrderPlacementEvent {
  final OrderSubmissionEntity order;

  const OrderPlacementRequested(this.order);
}

sealed class OrderPlacementState {
  const OrderPlacementState();
}

class OrderPlacementInitial extends OrderPlacementState {
  const OrderPlacementInitial();
}

class OrderPlacementLoading extends OrderPlacementState {
  const OrderPlacementLoading();
}

class OrderPlacementSuccess extends OrderPlacementState {
  const OrderPlacementSuccess();
}

class OrderPlacementFailure extends OrderPlacementState {
  final String message;

  const OrderPlacementFailure(this.message);
}

class OrderPlacementBloc
    extends Bloc<OrderPlacementEvent, OrderPlacementState> {
  final PlaceOrder placeOrder;

  OrderPlacementBloc({required this.placeOrder})
    : super(const OrderPlacementInitial()) {
    on<OrderPlacementRequested>(_onRequested);
  }

  Future<void> _onRequested(
    OrderPlacementRequested event,
    Emitter<OrderPlacementState> emit,
  ) async {
    emit(const OrderPlacementLoading());
    final result = await placeOrder(event.order);
    result.fold(
      (failure) => emit(OrderPlacementFailure(failure.message)),
      (_) => emit(const OrderPlacementSuccess()),
    );
  }
}
