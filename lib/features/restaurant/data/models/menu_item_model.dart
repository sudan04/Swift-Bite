import 'package:swift_bite/core/common/entities/menu_item_entity.dart';

class MenuItemModel extends MenuItemEntity {
  MenuItemModel({
    super.id,
    required super.name,
    required super.image,
    required super.category,
    required super.isAvailable,
    required super.isVeg,
    required super.price,
    super.description,
    super.preparationTime,
  });

  factory MenuItemModel.fromJson(String id, Map<String, dynamic> json) {
    return MenuItemModel(
      id: id,
      name: json['name'] as String,
      image: json['image'] as String?,
      category: json['category'] as String,
      isAvailable: json['isAvailable'] as bool? ?? true,
      isVeg: json['isVeg'] as bool? ?? false,
      price: (json['price'] as num).toDouble(),
      preparationTime: (json['preparation_time'] as num?)?.toInt(),
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'image': image,
      'category': category,
      'isAvailable': isAvailable,
      'isVeg': isVeg,
      'price': price,
      'description': description,
      'preparation_time': preparationTime,
    };
  }

  MenuItemModel copyWith({
    String? id,
    String? name,
    String? image,
    String? category,
    bool? isAvailable,
    bool? isVeg,
    double? price,
  }) {
    return MenuItemModel(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      category: category ?? this.category,
      isAvailable: isAvailable ?? this.isAvailable,
      isVeg: isVeg ?? this.isVeg,
      price: price ?? this.price,
    );
  }
}
