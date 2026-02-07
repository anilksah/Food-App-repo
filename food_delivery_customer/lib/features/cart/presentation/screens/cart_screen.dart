import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:food_delivery_customer/core/theme/colors.dart';
import 'package:food_delivery_customer/core/theme/spacing.dart';
import 'package:food_delivery_customer/shared/widgets/buttons/primary_button.dart';
import 'package:food_delivery_customer/shared/widgets/cards/cart_item_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock cart data
    final List<Map<String, dynamic>> cartItems = [
      {
        'name': 'Classic Whopper Burger',
        'price': 450.0,
        'quantity': 1,
        'imageUrl': 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=200&q=80',
      },
      {
        'name': 'Golden Fries (Large)',
        'price': 180.0,
        'quantity': 2,
        'imageUrl': 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=200&q=80',
      },
    ];

    double subtotal = 0;
    for (var item in cartItems) {
      subtotal += item['price'] * item['quantity'];
    }
    const double deliveryFee = 50.0;
    const double serviceFee = 20.0;
    final double total = subtotal + deliveryFee + serviceFee;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
      ),
      body: Column(
        children: [
          // Items List
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: cartItems.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return CartItemCard(
                  name: item['name'],
                  price: item['price'],
                  quantity: item['quantity'],
                  imageUrl: item['imageUrl'],
                  onIncrement: () {},
                  onDecrement: () {},
                  onRemove: () {},
                );
              },
            ),
          ),
          
          // Price Summary
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.surfaceLight,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(AppSpacing.radiusLg)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _SummaryRow(label: 'Subtotal', value: 'NPR ${subtotal.toStringAsFixed(0)}'),
                  const SizedBox(height: 8),
                  const _SummaryRow(label: 'Delivery Fee', value: 'NPR 50'),
                  const SizedBox(height: 8),
                  const _SummaryRow(label: 'Service Fee', value: 'NPR 20'),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(),
                  ),
                  _SummaryRow(
                    label: 'Total', 
                    value: 'NPR ${total.toStringAsFixed(0)}',
                    isTotal: true,
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    label: 'Proceed to Checkout',
                    onPressed: () => context.push('/checkout'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                fontSize: isTotal ? 18 : 16,
              ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                fontSize: isTotal ? 18 : 16,
                color: isTotal ? AppColors.primary : null,
              ),
        ),
      ],
    );
  }
}
