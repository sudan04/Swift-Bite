import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/features/customer/cart/domain/entities/cart_entry.dart';

class CartLocalDataSource {
  CartLocalDataSource._();

  static final CartLocalDataSource instance = CartLocalDataSource._();

  static const _databaseName = 'swift_bite.db';
  static const _tableName = 'cart_items';
  static const _databaseVersion = 1;

  Database? _database;

  Future<Database> get _db async {
    if (_database != null) return _database!;

    final databasePath = await getDatabasesPath();
    _database = await openDatabase(
      path.join(databasePath, _databaseName),
      version: _databaseVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
            item_id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            price REAL NOT NULL,
            is_available INTEGER NOT NULL,
            image TEXT,
            category TEXT NOT NULL,
            is_veg INTEGER NOT NULL,
            description TEXT,
            preparation_time INTEGER,
            quantity INTEGER NOT NULL CHECK (quantity > 0)
          )
        ''');
      },
    );
    return _database!;
  }

  Future<List<CartEntry>> getItems() async {
    final rows = await (await _db).query(_tableName);
    return rows.map((row) {
      final item = MenuItemEntity(
        id: row['item_id'] as String,
        name: row['name'] as String,
        price: (row['price'] as num).toDouble(),
        isAvailable: (row['is_available'] as int) == 1,
        image: row['image'] as String?,
        category: row['category'] as String,
        isVeg: (row['is_veg'] as int) == 1,
        description: row['description'] as String?,
        preparationTime: row['preparation_time'] as int?,
      );
      return CartEntry(item: item, quantity: row['quantity'] as int);
    }).toList();
  }

  Future<void> addItem(MenuItemEntity item) async {
    final id = item.id;
    if (id == null) return;

    final db = await _db;
    await db.transaction((transaction) async {
      final existing = await transaction.query(
        _tableName,
        columns: ['quantity'],
        where: 'item_id = ?',
        whereArgs: [id],
        limit: 1,
      );
      final quantity = existing.isEmpty
          ? 1
          : (existing.first['quantity'] as int) + 1;
      await transaction.insert(
        _tableName,
        _itemValues(item, quantity),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });
  }

  Future<void> removeItem(String itemId) async {
    final db = await _db;
    await db.transaction((transaction) async {
      final existing = await transaction.query(
        _tableName,
        columns: ['quantity'],
        where: 'item_id = ?',
        whereArgs: [itemId],
        limit: 1,
      );
      if (existing.isEmpty) return;

      final quantity = existing.first['quantity'] as int;
      if (quantity == 1) {
        await transaction.delete(
          _tableName,
          where: 'item_id = ?',
          whereArgs: [itemId],
        );
      } else {
        await transaction.update(
          _tableName,
          {'quantity': quantity - 1},
          where: 'item_id = ?',
          whereArgs: [itemId],
        );
      }
    });
  }

  Future<void> clear() async {
    await (await _db).delete(_tableName);
  }

  Map<String, Object?> _itemValues(MenuItemEntity item, int quantity) {
    return {
      'item_id': item.id,
      'name': item.name,
      'price': item.price,
      'is_available': item.isAvailable ? 1 : 0,
      'image': item.image,
      'category': item.category,
      'is_veg': item.isVeg ? 1 : 0,
      'description': item.description,
      'preparation_time': item.preparationTime,
      'quantity': quantity,
    };
  }
}
