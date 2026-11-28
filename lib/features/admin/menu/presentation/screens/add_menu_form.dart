import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/core/common/widgets/field_label.dart';
import 'package:swift_bite/core/common/widgets/responsive_content.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/features/admin/menu/presentation/bloc/menu_items_bloc.dart';
import 'package:swift_bite/features/admin/menu/presentation/widgets/add_menu_field.dart';
import 'package:swift_bite/features/admin/menu/presentation/widgets/menu_item_photo_upload_box.dart';

class AddMenuForm extends StatefulWidget {
  const AddMenuForm({super.key, this.menuItem});

  final MenuItemEntity? menuItem;

  bool get isEditing => menuItem != null;

  @override
  State<AddMenuForm> createState() => _AddMenuFormState();
}

class _AddMenuFormState extends State<AddMenuForm> {
  final _formKey = GlobalKey<FormState>();

  static final categories = ["Dinner", "Snacks", "Drinks"];

  final TextEditingController _dishNameCon = TextEditingController();
  final TextEditingController _descriptionCon = TextEditingController();
  final TextEditingController _priceCon = TextEditingController();
  final TextEditingController _pretationTimeCon = TextEditingController();
  late String selectedCategory;
  bool isVeg = false;
  bool isAvailable = true;
  File? selectedImage; // a newly-picked photo, if any
  String? existingImageUrl; // the item's current photo, when editing

  @override
  void initState() {
    super.initState();
    selectedCategory = categories[0];

    final item = widget.menuItem;
    if (item != null) {
      _dishNameCon.text = item.name;
      _descriptionCon.text = item.description ?? '';
      _priceCon.text = item.price.toString();
      selectedCategory = categories.contains(item.category)
          ? item.category
          : categories[0];
      isVeg = item.isVeg;
      isAvailable = item.isAvailable;
      existingImageUrl = item.image;
      _pretationTimeCon.text = item.preparationTime != null
          ? item.preparationTime.toString()
          : "";
    }
  }

  @override
  void dispose() {
    _dishNameCon.dispose();
    _descriptionCon.dispose();
    _priceCon.dispose();
    _pretationTimeCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEditing ? "Edit menu item" : "Add menu item",
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: 640,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // dish image upload — shows existing photo if editing and none picked yet
                    MenuItemPhotoUploadBox(
                      initialImageUrl: existingImageUrl,
                      onImageSelected: (picked) {
                        setState(() => selectedImage = picked);
                      },
                    ),

                    const SizedBox(height: 15),
                    FieldLabel("Dish name*"),
                    AddMenuField(
                      hintText: "Chicken MO:MO",
                      controller: _dishNameCon,
                    ),

                    const SizedBox(height: 15),
                    FieldLabel("Description"),
                    AddMenuField(
                      hintText: "Steamed dumplings filled with chicken...",
                      controller: _descriptionCon,
                      maxLines: 2,
                      textInputType: TextInputType.text,
                    ),

                    const SizedBox(height: 15),
                    FieldLabel("Price(रू)*"),
                    AddMenuField(
                      hintText: "180",
                      controller: _priceCon,
                      textInputType: TextInputType.number,
                    ),

                    const SizedBox(height: 15),
                    FieldLabel("Category*"),
                    Container(
                      width: double.infinity,
                      height: 60,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: palette.surface1,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedCategory,
                          icon: const Icon(Icons.arrow_drop_down, size: 18),
                          isDense: true,
                          style: TextStyle(
                            color: palette.textPrimary,
                            fontSize: 13,
                          ),
                          items: categories
                              .map(
                                (c) =>
                                    DropdownMenuItem(value: c, child: Text(c)),
                              )
                              .toList(),
                          onChanged: (value) {
                            setState(() => selectedCategory = value!);
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),
                    FieldLabel("Preparation time(min)"),
                    AddMenuField(hintText: "15", controller: _pretationTimeCon),

                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Vegetarian",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Mark if dish is veg",
                              style: TextStyle(
                                fontSize: 16,
                                color: palette.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        Switch(
                          value: isVeg,
                          onChanged: (value) => setState(() => isVeg = value),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Available now",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Show to customers",
                              style: TextStyle(
                                fontSize: 16,
                                color: palette.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        Switch(
                          value: isAvailable,
                          onChanged: (value) =>
                              setState(() => isAvailable = value),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),
                    SizedBox(
                      height: 60,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _handleSubmit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: palette.brandGreen,
                          foregroundColor: const Color(0xFF1E293B),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                        child: Text(
                          widget.isEditing ? 'Save changes' : 'Save',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleSubmit() {
    final price = double.tryParse(_priceCon.text.trim());

    if (_dishNameCon.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Dish name is required')));
      return;
    }
    if (price == null || price < 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Enter a valid price')));
      return;
    }
    // Photo required only when adding — editing keeps the existing photo
    // unless the user explicitly picks a new one.
    if (!widget.isEditing && selectedImage == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please add a photo')));
      return;
    }

    final restaurantId = FirebaseAuth.instance.currentUser!.uid;

    if (widget.isEditing) {
      final updatedItem = MenuItemEntity(
        id: widget.menuItem!.id,
        name: _dishNameCon.text.trim(),
        price: price,
        isAvailable: isAvailable,
        category: selectedCategory,
        isVeg: isVeg,
        description: _descriptionCon.text.trim(),
        preparationTime: int.tryParse(_pretationTimeCon.text.trim()),
        image: existingImageUrl,
      );

      context.read<MenuBloc>().add(
        MenuItemUpdated(
          restaurantId: restaurantId,
          item: updatedItem,
          photo: selectedImage,
        ),
      );
    } else {
      final newItem = MenuItemEntity(
        name: _dishNameCon.text.trim(),
        price: price,
        isAvailable: isAvailable,
        category: selectedCategory,
        isVeg: isVeg,
        description: _descriptionCon.text.trim(),
        preparationTime: int.tryParse(_pretationTimeCon.text.trim()),
      );

      context.read<MenuBloc>().add(
        MenuItemAdded(
          restaurantId: restaurantId,
          item: newItem,
          photo: selectedImage,
        ),
      );
    }

    Navigator.pop(context);
  }
}
