import 'package:swift_bite/core/common/entities/menu_item_entity.dart';

class CartEntry {
  final MenuItemEntity item;
  final int quantity;

  const CartEntry({required this.item, required this.quantity});

  CartEntry copyWith({int? quantity}) {
    return CartEntry(item: item, quantity: quantity ?? this.quantity);
  }
}
