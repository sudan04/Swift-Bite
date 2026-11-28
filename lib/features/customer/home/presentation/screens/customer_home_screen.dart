import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/widgets/responsive_content.dart';
import 'package:swift_bite/core/common/entities/menu_item_entity.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/features/customer/cart/presentation/controllers/cart_controller.dart';
import 'package:swift_bite/features/customer/home/presentation/bloc/customer_menu_bloc.dart';
import 'package:swift_bite/features/customer/home/presentation/bloc/customer_restaurant_profile_bloc.dart';

class CustomerHomeScreen extends StatefulWidget {
  final CartController cart;

  const CustomerHomeScreen({super.key, required this.cart});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    context.read<CustomerMenuBloc>().add(const CustomerMenuStarted('main'));
    context.read<CustomerRestaurantProfileBloc>().add(
      const CustomerRestaurantProfileStarted(restaurantId: 'main'),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<MenuItemEntity> _filterItems(List<MenuItemEntity> items) {
    return items.where((item) {
      if (!item.isAvailable) return false;
      if (_selectedCategory != 'All' && item.category != _selectedCategory) {
        return false;
      }

      final query = _query;
      return query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query) ||
          (item.description?.toLowerCase().contains(query) ?? false);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Scaffold(
      backgroundColor: palette.bgScaffold,
      body: SafeArea(
        child: ResponsiveContent(
          maxWidth: 820,
          child: BlocBuilder<CustomerMenuBloc, CustomerMenuState>(
            builder: (context, menuState) {
              final allItems = menuState is CustomerMenuLoaded
                  ? menuState.items
                  : <MenuItemEntity>[];
              final categories = [
                'All',
                ...allItems
                    .where((item) => item.isAvailable)
                    .map((item) => item.category)
                    .where((category) => category.trim().isNotEmpty)
                    .toSet(),
              ];
              final items = _filterItems(allItems);

              return CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _buildDeliveryHeader()),
                  SliverToBoxAdapter(child: _buildRestaurantHeader()),
                  SliverToBoxAdapter(child: _buildSearchBar()),
                  SliverToBoxAdapter(child: _buildCategoryChips(categories)),
                  if (menuState is CustomerMenuInitial ||
                      menuState is CustomerMenuLoading)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (menuState is CustomerMenuError)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Text(
                          'Something went wrong: ${menuState.message}',
                        ),
                      ),
                    )
                  else if (menuState is CustomerMenuLoaded && items.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Text(
                          allItems.where((item) => item.isAvailable).isEmpty
                              ? 'No menu items available yet.'
                              : 'No menu items match your search.',
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
                      sliver: SliverList.separated(
                        itemCount: items.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          return _CustomerMenuItemCard(
                            item: items[index],
                            cart: widget.cart,
                          );
                        },
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildDeliveryHeader() {
    final palette = AppPalette.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
      child: Text.rich(
        TextSpan(
          text: 'Deliver to\n',
          style: TextStyle(fontSize: 12, color: palette.textSecondary),
          children: [
            TextSpan(
              text: 'Home, [Your address]',
              style: TextStyle(
                fontSize: 14,
                color: palette.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRestaurantHeader() {
    return BlocBuilder<
      CustomerRestaurantProfileBloc,
      CustomerRestaurantProfileState
    >(
      builder: (context, state) {
        final palette = AppPalette.of(context);
        final profile = state is CustomerRestaurantProfileLoaded
            ? state.profile
            : null;

        return Container(
          margin: const EdgeInsets.fromLTRB(12, 8, 12, 12),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: palette.surface2,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: palette.brandOrangeLight,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: profile?.photoUrl == null
                    ? Icon(
                        Icons.ramen_dining,
                        color: palette.brandOrangeDark,
                        size: 28,
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.network(
                          profile!.photoUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.ramen_dining,
                            color: palette.brandOrangeDark,
                            size: 28,
                          ),
                        ),
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile?.name ?? 'Restaurant',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      [
                        if (profile?.cuisineType.isNotEmpty == true)
                          profile!.cuisineType,
                        'Free delivery',
                        '30 min',
                      ].join(' · '),
                      style: TextStyle(
                        fontSize: 12,
                        color: palette.textSecondary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: palette.brandGreenLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Open now',
                  style: TextStyle(
                    color: palette.brandGreenDark,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSearchBar() {
    final palette = AppPalette.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: TextField(
        controller: _searchController,
        onChanged: (value) =>
            setState(() => _query = value.trim().toLowerCase()),
        decoration: InputDecoration(
          hintText: 'Search menu items',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _query.isEmpty
              ? null
              : IconButton(
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _query = '');
                  },
                  icon: const Icon(Icons.close),
                ),
          filled: true,
          fillColor: palette.surface1,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChips(List<String> categories) {
    final palette = AppPalette.of(context);
    return SizedBox(
      height: 58,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          final selected = category == _selectedCategory;
          return ChoiceChip(
            label: Text(category),
            selected: selected,
            onSelected: (_) => setState(() => _selectedCategory = category),
            selectedColor: palette.brandOrange,
            backgroundColor: palette.surface2,
            labelStyle: TextStyle(
              color: selected ? const Color(0xFF1E293B) : palette.textPrimary,
              fontSize: 12,
            ),
            side: BorderSide(color: palette.border),
            showCheckmark: false,
          );
        },
      ),
    );
  }
}

class _CustomerMenuItemCard extends StatelessWidget {
  final MenuItemEntity item;
  final CartController cart;

  const _CustomerMenuItemCard({required this.item, required this.cart});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return ValueListenableBuilder<Map<String, CartEntry>>(
      valueListenable: cart.entries,
      builder: (context, entries, _) {
        final quantity = entries[item.id]?.quantity ?? 0;

        return Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: palette.surface2,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: palette.border),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (item.description?.isNotEmpty == true) ...[
                      const SizedBox(height: 3),
                      Text(
                        item.description!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: palette.textSecondary,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Text(
                      'Rs ${item.price.toStringAsFixed(0)}',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: item.image == null
                    ? Container(
                        width: 76,
                        height: 76,
                        color: palette.brandOrangeLight,
                        child: Icon(
                          Icons.ramen_dining,
                          color: palette.brandOrangeDark,
                        ),
                      )
                    : Image.network(
                        item.image!,
                        width: 76,
                        height: 76,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 76,
                          height: 76,
                          color: palette.brandOrangeLight,
                          child: Icon(
                            Icons.ramen_dining,
                            color: palette.brandOrangeDark,
                          ),
                        ),
                      ),
              ),
              const SizedBox(width: 8),
              quantity == 0
                  ? _AddButton(onPressed: () => cart.add(item))
                  : _QuantityButton(
                      quantity: quantity,
                      onAdd: () => cart.add(item),
                      onRemove: () => cart.remove(item),
                    ),
            ],
          ),
        );
      },
    );
  }
}

class _AddButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _AddButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return IconButton(
      onPressed: onPressed,
      style: IconButton.styleFrom(
        backgroundColor: palette.brandOrange,
        foregroundColor: const Color(0xFF1E293B),
      ),
      icon: const Icon(Icons.add),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const _QuantityButton({
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Container(
      decoration: BoxDecoration(
        color: palette.brandOrange,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onRemove,
            icon: const Icon(Icons.remove, color: Color(0xFF1E293B), size: 16),
            constraints: const BoxConstraints(minWidth: 28, minHeight: 32),
            padding: EdgeInsets.zero,
          ),
          Text(
            '$quantity',
            style: const TextStyle(
              color: Color(0xFF1E293B),
              fontWeight: FontWeight.bold,
            ),
          ),
          IconButton(
            onPressed: onAdd,
            icon: const Icon(Icons.add, color: Color(0xFF1E293B), size: 16),
            constraints: const BoxConstraints(minWidth: 28, minHeight: 32),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }
}
