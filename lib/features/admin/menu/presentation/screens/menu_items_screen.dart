import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/core/common/widgets/responsive_content.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/features/admin/menu/presentation/bloc/menu_items_bloc.dart';
import 'package:swift_bite/features/admin/menu/presentation/screens/add_menu_form.dart';
import 'package:swift_bite/features/admin/menu/presentation/widgets/menu_item_card.dart';

class MenuItemsScreen extends StatefulWidget {
  const MenuItemsScreen({super.key});

  @override
  State<MenuItemsScreen> createState() => _MenuItemsState();
}

class _MenuItemsState extends State<MenuItemsScreen> {
  late final String restaurantId;

  @override
  void initState() {
    super.initState();
    restaurantId = FirebaseAuth.instance.currentUser!.uid;
    context.read<MenuBloc>().add(MenuStarted(restaurantId));
  }

  Map<String, List<MenuItemEntity>> _groupByCategory(
    List<MenuItemEntity> items,
  ) {
    final grouped = <String, List<MenuItemEntity>>{};
    for (final item in items) {
      grouped.putIfAbsent(item.category, () => []).add(item);
    }
    return grouped;
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Scaffold(
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: 760,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Menu',
                      style: TextStyle(
                        fontSize: 24,
                        color: palette.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      width: 120,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AddMenuForm(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: palette.brandGreen,
                          foregroundColor: const Color(0xFF1E293B),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        child: const Text(
                          '+ Add item',
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: BlocConsumer<MenuBloc, MenuState>(
                    listenWhen: (previous, current) =>
                        current is MenuActionFailure,
                    buildWhen: (previous, current) =>
                        current is! MenuActionFailure,
                    listener: (context, state) {
                      if (state is MenuActionFailure) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(state.message)));
                      }
                    },
                    builder: (context, state) {
                      if (state is MenuInitial) {
                        return const Center(
                          child: Text('STILL INITIAL — event never processed'),
                        );
                      }
                      if (state is MenuLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (state is MenuError) {
                        return Center(
                          child: Text('Something went wrong: ${state.message}'),
                        );
                      }

                      if (state is MenuLoaded) {
                        if (state.items.isEmpty) {
                          return const Center(
                            child: Text(
                              'No menu items yet — add your first one!',
                            ),
                          );
                        }

                        final grouped = _groupByCategory(state.items);

                        return ListView(
                          children: [
                            for (final category in grouped.keys) ...[
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 8,
                                ),
                                child: Text(
                                  category.toUpperCase(),
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.5,
                                    color: palette.textSecondary,
                                  ),
                                ),
                              ),
                              for (final item in grouped[category]!) ...[
                                MenuItemCard(
                                  item: item,
                                  onAvailabilityChanged: (value) {
                                    context.read<MenuBloc>().add(
                                      MenuItemAvailabilityToggled(
                                        restaurantId: restaurantId,
                                        itemId: item.id!,
                                        isAvailable: value,
                                      ),
                                    );
                                  },
                                  onEdit: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            AddMenuForm(menuItem: item),
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(height: 10),
                              ],
                              const SizedBox(height: 6),
                            ],
                          ],
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
