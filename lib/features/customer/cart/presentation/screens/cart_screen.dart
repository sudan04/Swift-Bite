import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:swift_bite/core/common/cubit/app_user_cubit.dart';
import 'package:swift_bite/core/common/entities/order_item_entity.dart';
import 'package:swift_bite/core/common/widgets/responsive_content.dart';
import 'package:swift_bite/core/theme/app_palette.dart';
import 'package:swift_bite/features/customer/cart/presentation/controllers/cart_controller.dart';
import 'package:swift_bite/features/customer/orders/domain/entities/order_submission_entity.dart';
import 'package:swift_bite/features/customer/orders/presentation/bloc/order_placement_bloc.dart';

class CartScreen extends StatelessWidget {
  final CartController cart;

  const CartScreen({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Scaffold(
      backgroundColor: palette.bgScaffold,
      appBar: AppBar(
        title: const Text('Cart'),
        backgroundColor: palette.surface2,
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
                            style: TextStyle(color: palette.brandRed),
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
                              leading: _CartItemImage(
                                imageUrl: entry.item.image,
                              ),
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

class _CartItemImage extends StatelessWidget {
  final String? imageUrl;

  const _CartItemImage({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: imageUrl == null || imageUrl!.trim().isEmpty
          ? Container(
              width: 56,
              height: 56,
              color: palette.brandOrangeLight,
              alignment: Alignment.center,
              child: Icon(Icons.ramen_dining, color: palette.brandOrangeDark),
            )
          : Image.network(
              imageUrl!,
              width: 56,
              height: 56,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 56,
                height: 56,
                color: palette.brandOrangeLight,
                alignment: Alignment.center,
                child: Icon(Icons.ramen_dining, color: palette.brandOrangeDark),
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
                onPressed: () => showDialog<void>(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) => _CheckoutDialog(cart: cart),
                ),
                child: const Text('Continue to checkout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckoutDialog extends StatefulWidget {
  final CartController cart;

  const _CheckoutDialog({required this.cart});

  @override
  State<_CheckoutDialog> createState() => _CheckoutDialogState();
}

class _CheckoutDialogState extends State<_CheckoutDialog> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController();

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrderPlacementBloc, OrderPlacementState>(
      listener: (context, state) {
        if (state is OrderPlacementSuccess) {
          final messenger = ScaffoldMessenger.of(context);
          widget.cart.clear().whenComplete(() {
            if (!context.mounted) return;
            Navigator.of(context).pop();
            messenger.showSnackBar(
              const SnackBar(content: Text('Order placed successfully.')),
            );
          });
        }
      },
      builder: (context, state) {
        final isLoading = state is OrderPlacementLoading;
        return PopScope(
          canPop: !isLoading,
          child: AlertDialog(
            title: const Text('Checkout'),
            content: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _addressController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Delivery address',
                      hintText: 'Enter your full delivery address',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Enter a delivery address.'
                        : null,
                  ),
                  const SizedBox(height: 16),
                  const Text('Payment method: Cash on delivery'),
                  if (state is OrderPlacementFailure) ...[
                    const SizedBox(height: 12),
                    Text(
                      state.message,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: isLoading ? null : () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: isLoading ? null : () => _placeOrder(context),
                child: isLoading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Place order'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _placeOrder(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    final userState = context.read<AppUserCubit>().state;
    if (userState is! AppUserLoggedIn) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sign in before placing an order.')),
      );
      return;
    }

    final items = widget.cart.entries.value.entries
        .map(
          (entry) => OrderItemEntity(
            productId: entry.key,
            name: entry.value.item.name,
            price: entry.value.item.price,
            quantity: entry.value.quantity,
          ),
        )
        .toList(growable: false);

    if (items.isEmpty) return;

    context.read<OrderPlacementBloc>().add(
      OrderPlacementRequested(
        OrderSubmissionEntity(
          customerId: userState.user.id,
          items: items,
          total: widget.cart.total,
          address: _addressController.text.trim(),
        ),
      ),
    );
  }
}
