class MenuItemEntity {
  final String? id;
  final String name;
  final double price;
  final bool isAvailable;
  final String? image;
  final String category;
  final bool isVeg;
  final String? description;
  final int? preparationTime;

  const MenuItemEntity({
    required this.name,
    required this.price,
    required this.isAvailable,
    this.image,
    this.id,
    required this.category,
    required this.isVeg,
    this.description,
    this.preparationTime,
  });
}
