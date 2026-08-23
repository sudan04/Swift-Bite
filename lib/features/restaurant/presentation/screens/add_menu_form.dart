import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/core/common/widgets/field_label.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/features/restaurant/presentation/bloc/menu_items_bloc.dart';
import 'package:swift_bite/features/restaurant/presentation/widgets/add_menu_field.dart';
import 'package:swift_bite/features/restaurant/presentation/widgets/menu_item_photo_upload_box.dart';

class AddMenuForm extends StatefulWidget {
  const AddMenuForm({super.key, this.menuItem});

  final MenuItemEntity? menuItem;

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
  String selectedCategory = categories[0];
  bool isVeg = false;
  bool isAvailable = true;
  File? selectedImage;

  @override
  void dispose() {
    super.dispose();
    _dishNameCon.dispose();
    _descriptionCon.dispose();
    _priceCon.dispose();
    _pretationTimeCon.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Add menu item",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 8),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // dish image upload
                  MenuItemPhotoUploadBox(
                    onImageSelected: (picked) {
                      selectedImage = picked;
                    },
                  ),

                  SizedBox(height: 15),
                  //dish name
                  FieldLabel("Dish name*"),
                  AddMenuField(
                    hintText: "Chicken MO:MO",
                    controller: _dishNameCon,
                  ),

                  SizedBox(height: 15),
                  // description
                  FieldLabel("Description"),
                  AddMenuField(
                    hintText: "Steamed dumplings filled with chicken...",
                    controller: _descriptionCon,
                    maxLines: 2,
                    textInputType: TextInputType.text,
                  ),

                  SizedBox(height: 15),
                  //price
                  FieldLabel("Price(रू)*"),
                  AddMenuField(
                    hintText: "180",
                    controller: _priceCon,
                    textInputType: TextInputType.number,
                  ),

                  SizedBox(height: 15),
                  FieldLabel("Category*"),
                  Container(
                    width: double.infinity,
                    height: 60,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF1F5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedCategory,
                        icon: const Icon(Icons.arrow_drop_down, size: 18),
                        isDense: true,
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 13,
                        ),
                        items: categories
                            .map(
                              (c) => DropdownMenuItem(value: c, child: Text(c)),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() => selectedCategory = value!);
                        },
                      ),
                    ),
                  ),
                  //preparation time
                  SizedBox(height: 15),
                  FieldLabel("Preparation time(min)"),
                  AddMenuField(hintText: "15", controller: _pretationTimeCon),

                  SizedBox(height: 15),
                  // is veg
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
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ],
                      ),

                      Switch(
                        value: isVeg,
                        onChanged: (value) {
                          setState(() {
                            isVeg = value;
                          });
                        },
                      ),
                    ],
                  ),

                  SizedBox(height: 15),
                  // is Available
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
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ],
                      ),

                      Switch(
                        value: isAvailable,
                        onChanged: (value) {
                          setState(() {
                            isAvailable = value;
                          });
                        },
                      ),
                    ],
                  ),

                  SizedBox(height: 15),

                  SizedBox(
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () => _handleSubmit(),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: palette.brandGreen,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      child: const Text(
                        'Save',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                ],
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
    if (selectedImage == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please add a photo')));
      return;
    }

    final item = MenuItemEntity(
      name: _dishNameCon.text.trim(),
      price: price,
      isAvailable: isAvailable,
      category: selectedCategory,
      isVeg: isVeg,
      description: _descriptionCon.text.trim(),
    );

    context.read<MenuBloc>().add(
      MenuItemAdded(
        restaurantId: FirebaseAuth.instance.currentUser!.uid,
        item: item,
        photo: selectedImage,
      ),
    );

    Navigator.pop(context);
  }
}
