import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/features/customer/cart/data/data_sources/cart_local_data_source.dart';
import 'package:swift_bite/features/customer/cart/domain/entities/cart_entry.dart';
import 'package:swift_bite/features/customer/cart/domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource dataSource;

  const CartRepositoryImpl({required this.dataSource});

  @override
  Future<List<CartEntry>> getItems() => dataSource.getItems();

  @override
  Future<void> addItem(MenuItemEntity item) => dataSource.addItem(item);

  @override
  Future<void> removeItem(String itemId) => dataSource.removeItem(itemId);

  @override
  Future<void> clear() => dataSource.clear();
}
