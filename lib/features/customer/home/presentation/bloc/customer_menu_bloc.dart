import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/admin/menu/domain/usecase/watch_menu_items_usecase.dart';

sealed class CustomerMenuEvent {
  const CustomerMenuEvent();
}

class CustomerMenuStarted extends CustomerMenuEvent {
  final String restaurantId;

  const CustomerMenuStarted(this.restaurantId);
}

class _CustomerMenuUpdated extends CustomerMenuEvent {
  final List<MenuItemEntity>? items;
  final Failure? failure;

  const _CustomerMenuUpdated({this.items, this.failure});
}

sealed class CustomerMenuState {
  const CustomerMenuState();
}

class CustomerMenuInitial extends CustomerMenuState {
  const CustomerMenuInitial();
}

class CustomerMenuLoading extends CustomerMenuState {
  const CustomerMenuLoading();
}

class CustomerMenuLoaded extends CustomerMenuState {
  final List<MenuItemEntity> items;

  const CustomerMenuLoaded(this.items);
}

class CustomerMenuError extends CustomerMenuState {
  final String message;

  const CustomerMenuError(this.message);
}

class CustomerMenuBloc extends Bloc<CustomerMenuEvent, CustomerMenuState> {
  final WatchMenuItemsUseCase watchMenuItems;
  StreamSubscription? _menuSubscription;

  CustomerMenuBloc({required this.watchMenuItems})
    : super(const CustomerMenuInitial()) {
    on<CustomerMenuStarted>(_onStarted);
    on<_CustomerMenuUpdated>(_onUpdated);
  }

  Future<void> _onStarted(
    CustomerMenuStarted event,
    Emitter<CustomerMenuState> emit,
  ) async {
    emit(const CustomerMenuLoading());
    await _menuSubscription?.cancel();
    _menuSubscription = watchMenuItems(event.restaurantId).listen(
      (result) => result.fold(
        (failure) => add(_CustomerMenuUpdated(failure: failure)),
        (items) => add(_CustomerMenuUpdated(items: items)),
      ),
      onError: (Object error, StackTrace stackTrace) {
        add(_CustomerMenuUpdated(failure: Failure(error.toString())));
      },
    );
  }

  void _onUpdated(_CustomerMenuUpdated event, Emitter<CustomerMenuState> emit) {
    if (event.failure != null) {
      emit(CustomerMenuError(event.failure!.message));
    } else {
      emit(CustomerMenuLoaded(event.items!));
    }
  }

  @override
  Future<void> close() async {
    await _menuSubscription?.cancel();
    return super.close();
  }
}
