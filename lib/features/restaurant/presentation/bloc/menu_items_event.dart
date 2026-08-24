part of 'menu_items_bloc.dart';

sealed class MenuEvent {
  const MenuEvent();
}

class MenuStarted extends MenuEvent {
  final String restaurantId;
  const MenuStarted(this.restaurantId);
}

// internal — bridges the stream subscription's callback into the bloc's event queue
class _MenuItemsUpdated extends MenuEvent {
  final List<MenuItemEntity>? items;
  final Failure? failure;
  const _MenuItemsUpdated({this.items, this.failure});
}

class MenuItemAdded extends MenuEvent {
  final String restaurantId;
  final MenuItemEntity item;
  final File? photo;
  const MenuItemAdded({
    required this.restaurantId,
    required this.item,
    this.photo,
  });
}

class MenuItemUpdated extends MenuEvent {
  final String restaurantId;
  final MenuItemEntity item;
  final File? photo;
  const MenuItemUpdated({
    required this.restaurantId,
    required this.item,
    this.photo,
  });
}

class MenuItemAvailabilityToggled extends MenuEvent {
  final String restaurantId;
  final String itemId;
  final bool isAvailable;
  const MenuItemAvailabilityToggled({
    required this.restaurantId,
    required this.itemId,
    required this.isAvailable,
  });
}

class MenuItemDeleted extends MenuEvent {
  final String restaurantId;
  final String itemId;
  const MenuItemDeleted({required this.restaurantId, required this.itemId});
}
