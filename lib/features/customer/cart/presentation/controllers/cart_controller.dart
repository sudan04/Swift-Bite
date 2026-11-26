export 'package:swift_bite/features/customer/cart/domain/entities/cart_entry.dart';

import 'package:flutter/foundation.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/features/customer/cart/data/data_sources/cart_local_data_source.dart';
import 'package:swift_bite/features/customer/cart/domain/entities/cart_entry.dart';

class CartController {
  final ValueNotifier<Map<String, CartEntry>> entries =
      ValueNotifier<Map<String, CartEntry>>({});
  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(true);
  final ValueNotifier<String?> error = ValueNotifier<String?>(null);

  final CartLocalDataSource _dataSource;
  late final Future<void> _ready;
  Future<void> _operations = Future<void>.value();

  CartController({CartLocalDataSource? dataSource})
    : _dataSource = dataSource ?? CartLocalDataSource.instance {
    _ready = _load();
  }

  Future<void> _load() async {
    try {
      entries.value = {
        for (final entry in await _dataSource.getItems())
          if (entry.item.id != null) entry.item.id!: entry,
      };
    } catch (exception) {
      error.value = 'Could not load cart: $exception';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _enqueue(Future<void> Function() operation) {
    final queued = _operations.then((_) async {
      await _ready;
      try {
        await operation();
        entries.value = {
          for (final entry in await _dataSource.getItems())
            if (entry.item.id != null) entry.item.id!: entry,
        };
        error.value = null;
      } catch (exception) {
        error.value = 'Could not update cart: $exception';
      }
    });
    _operations = queued;
    return queued;
  }

  Future<void> add(MenuItemEntity item) {
    final id = item.id;
    if (id == null) return Future<void>.value();
    return _enqueue(() => _dataSource.addItem(item));
  }

  Future<void> remove(MenuItemEntity item) {
    final id = item.id;
    if (id == null) return Future<void>.value();
    return _enqueue(() => _dataSource.removeItem(id));
  }

  Future<void> clear() {
    return _enqueue(_dataSource.clear);
  }

  int get itemCount =>
      entries.value.values.fold(0, (total, entry) => total + entry.quantity);

  double get total => entries.value.values.fold(
    0,
    (total, entry) => total + entry.item.price * entry.quantity,
  );

  void dispose() {
    entries.dispose();
    isLoading.dispose();
    error.dispose();
  }
}
