import 'dart:async';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/core/error/failure.dart';
import 'package:swift_bite/features/admin/menu/domain/usecase/add_menu_item_usercase.dart';
import 'package:swift_bite/features/admin/menu/domain/usecase/delete_menu_item_usecase.dart';
import 'package:swift_bite/features/admin/menu/domain/usecase/update_menu_item_availability_usecase.dart';
import 'package:swift_bite/features/admin/menu/domain/usecase/update_menu_item_usecase.dart';
import 'package:swift_bite/features/admin/menu/domain/usecase/watch_menu_items_usecase.dart';

part 'menu_items_event.dart';
part 'menu_items_state.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  final WatchMenuItemsUseCase watchMenuItems;
  final AddMenuItemUseCase addMenuItem;
  final UpdateMenuItemUseCase updateMenuItem;
  final UpdateMenuItemAvailabilityUseCase updateMenuItemAvailability;
  final DeleteMenuItemUseCase deleteMenuItem;

  StreamSubscription? _menuSubscription;

  MenuBloc({
    required this.watchMenuItems,
    required this.addMenuItem,
    required this.updateMenuItem,
    required this.updateMenuItemAvailability,
    required this.deleteMenuItem,
  }) : super(const MenuInitial()) {
    on<MenuStarted>(_onStarted);
    on<_MenuItemsUpdated>(_onItemsUpdated);
    on<MenuItemAdded>(_onItemAdded);
    on<MenuItemUpdated>(_onItemUpdated);
    on<MenuItemAvailabilityToggled>(_onAvailabilityToggled);
    on<MenuItemDeleted>(_onItemDeleted);
  }

  Future<void> _onStarted(MenuStarted event, Emitter<MenuState> emit) async {
    emit(const MenuLoading());

    await _menuSubscription?.cancel();
    _menuSubscription = watchMenuItems(event.restaurantId).listen(
      (either) {
        either.fold(
          (failure) => add(_MenuItemsUpdated(failure: failure)),
          (items) => add(_MenuItemsUpdated(items: items)),
        );
      },
      onError: (Object error, StackTrace stackTrace) {
        add(_MenuItemsUpdated(failure: Failure(error.toString())));
      },
    );
  }

  void _onItemsUpdated(_MenuItemsUpdated event, Emitter<MenuState> emit) {
    if (event.failure != null) {
      emit(MenuError(event.failure!.message));
    } else {
      emit(MenuLoaded(event.items!));
    }
  }

  Future<void> _onItemAdded(
    MenuItemAdded event,
    Emitter<MenuState> emit,
  ) async {
    final result = await addMenuItem(
      AddMenuItemParams(
        restaurantId: event.restaurantId,
        item: event.item,
        photo: event.photo,
      ),
    );

    result.fold(
      (failure) => emit(MenuActionFailure(failure.message)),
      // success: the live stream will push the updated list on its own
      (_) {},
    );
  }

  Future<void> _onItemUpdated(
    MenuItemUpdated event,
    Emitter<MenuState> emit,
  ) async {
    final result = await updateMenuItem(
      UpdateMenuItemParams(
        restaurantId: event.restaurantId,
        item: event.item,
        photo: event.photo,
      ),
    );

    result.fold((failure) => emit(MenuActionFailure(failure.message)), (_) {});
  }

  Future<void> _onAvailabilityToggled(
    MenuItemAvailabilityToggled event,
    Emitter<MenuState> emit,
  ) async {
    final result = await updateMenuItemAvailability(
      UpdateMenuItemAvailabilityParams(
        restaurantId: event.restaurantId,
        itemId: event.itemId,
        isAvailable: event.isAvailable,
      ),
    );

    result.fold((failure) => emit(MenuActionFailure(failure.message)), (_) {});
  }

  Future<void> _onItemDeleted(
    MenuItemDeleted event,
    Emitter<MenuState> emit,
  ) async {
    final result = await deleteMenuItem(
      DeleteMenuItemParams(
        restaurantId: event.restaurantId,
        itemId: event.itemId,
      ),
    );

    result.fold((failure) => emit(MenuActionFailure(failure.message)), (_) {});
  }

  @override
  Future<void> close() {
    _menuSubscription?.cancel();
    return super.close();
  }
}
