import 'package:flutter/material.dart';
import 'package:swift_bite/core/common/widgets/responsive_content.dart';
import 'package:swift_bite/features/customer/cart/presentation/controllers/cart_controller.dart';

class CartScreen extends StatelessWidget {
  final CartController cart;

  const CartScreen({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        title: const Text('Cart'),
        backgroundColor: const Color(0xFFF5F6F8),
        actions: [
          ValueListenableBuilder(
            valueListenable: cart.entries,
            builder: (context, entries, _) {
              if (entries.isEmpty) return const SizedBox.shrink();
              return TextButton(
                onPressed: cart.clear,
                child: const Text('Clear'),
              );
            },
          ),
        ],
      ),
      body: ResponsiveContent(
        maxWidth: 760,
        child: ValueListenableBuilder<bool>(
          valueListenable: cart.isLoading,
          builder: (context, isLoading, _) {
            if (isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            return Column(
              children: [
                ValueListenableBuilder<String?>(
                  valueListenable: cart.error,
                  builder: (context, error, _) => error == null
                      ? const SizedBox.shrink()
                      : Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            error,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                ),
                Expanded(
                  child: ValueListenableBuilder(
                    valueListenable: cart.entries,
                    builder: (context, entries, _) {
                      if (entries.isEmpty) {
                        return const Center(child: Text('Your cart is empty.'));
                      }

                      final lines = entries.values.toList();
                      return ListView.separated(
                        padding: const EdgeInsets.all(12),
                        itemCount: lines.length + 1,
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          if (index == lines.length) {
                            return _CartSummary(cart: cart);
                          }

                          final entry = lines[index];
                          return Card(
                            margin: EdgeInsets.zero,
                            child: ListTile(
                              title: Text(entry.item.name),
                              subtitle: Text(
                                'Rs ${entry.item.price.toStringAsFixed(0)} × ${entry.quantity}',
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () => cart.remove(entry.item),
                                    icon: const Icon(
                                      Icons.remove_circle_outline,
                                    ),
                                  ),
                                  Text('${entry.quantity}'),
                                  IconButton(
                                    onPressed: () => cart.add(entry.item),
                                    icon: const Icon(Icons.add_circle_outline),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CartSummary extends StatelessWidget {
  final CartController cart;

  const _CartSummary({required this.cart});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  'Rs ${cart.total.toStringAsFixed(0)}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {},
                child: const Text('Continue to checkout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
