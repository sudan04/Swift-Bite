import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/features/customer/home/domain/entities/customer_restaurant_entity.dart';
import 'package:swift_bite/features/customer/home/presentation/bloc/customer_home_bloc.dart';
import 'package:swift_bite/features/customer/home/presentation/widgets/restaurant_card.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();

    // Load restaurants when the screen starts
    context.read<CustomerHomeBloc>().add(const CustomerHomeStarted());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CustomerRestaurantEntity> _filterRestaurants(
    List<CustomerRestaurantEntity> restaurants,
  ) {
    if (_query.isEmpty) return restaurants;

    return restaurants.where((restaurant) {
      final name = restaurant.name.toLowerCase();
      final cuisine = restaurant.cuisineType.toLowerCase();

      return name.contains(_query) || cuisine.contains(_query);
    }).toList();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _query = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: GestureDetector(
            onTap: FocusScope.of(context).unfocus,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search Bar
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey.shade500, size: 30),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          onChanged: (value) {
                            setState(() {
                              _query = value.trim().toLowerCase();
                            });
                          },
                          decoration: InputDecoration(
                            hintText: 'Search restaurants...',
                            hintStyle: TextStyle(color: Colors.grey.shade500),
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                      if (_query.isNotEmpty) ...[
                        SizedBox(width: 6),
                        GestureDetector(
                          onTap: _clearSearch,
                          child: Icon(
                            Icons.close,
                            color: Colors.grey.shade500,
                            size: 18,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Nearby restaurants',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                // 🍴 Restaurant List
                Expanded(
                  child: BlocBuilder<CustomerHomeBloc, CustomerHomeState>(
                    builder: (context, state) {
                      if (state is CustomerHomeInitial ||
                          state is CustomerHomeLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (state is CustomerHomeError) {
                        return Center(
                          child: Text('Something went wrong: ${state.message}'),
                        );
                      }

                      if (state is CustomerHomeLoaded) {
                        final filteredRestaurants = _filterRestaurants(
                          state.restaurants,
                        );

                        if (state.restaurants.isEmpty) {
                          return const Center(
                            child: Text('No restaurants available yet.'),
                          );
                        }

                        if (filteredRestaurants.isEmpty) {
                          return Center(
                            child: Text('No restaurants match "$_query"'),
                          );
                        }

                        return ListView.separated(
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          itemCount: filteredRestaurants.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final restaurant = filteredRestaurants[index];

                            return RestaurantCard(
                              restaurant: restaurant,
                              onTap: () {
                                // Navigate to restaurant details/menu later
                              },
                            );
                          },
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
