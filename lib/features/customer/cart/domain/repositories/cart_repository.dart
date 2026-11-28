import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/features/customer/cart/domain/entities/cart_entry.dart';

abstract interface class CartRepository {
  Future<List<CartEntry>> getItems();

  Future<void> addItem(MenuItemEntity item);

  Future<void> removeItem(String itemId);

  Future<void> clear();
}
