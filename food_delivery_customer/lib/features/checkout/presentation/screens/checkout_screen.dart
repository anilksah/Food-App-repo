import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:food_delivery_customer/core/theme/colors.dart';
import 'package:food_delivery_customer/core/theme/spacing.dart';
import 'package:food_delivery_customer/shared/widgets/buttons/primary_button.dart';
import 'package:food_delivery_customer/features/checkout/presentation/widgets/payment_method_card.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int selectedPaymentIndex = 0; // default to COD

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Delivery Address Section
            _SectionTitle(title: 'Delivery Address'),
            Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                side: const BorderSide(color: AppColors.dividerLight),
              ),
              child: ListTile(
                leading: const Icon(Icons.location_on, color: AppColors.primary),
                title: const Text('Home', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text('Janakpur Dham, Ward No. 4, Temple Road, Janakpur, Nepal'),
                trailing: TextButton(
                  onPressed: () {},
                  child: const Text('Change'),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Payment Method Section
            _SectionTitle(title: 'Payment Method'),
            PaymentMethodCard(
              title: 'Cash on Delivery',
              subtitle: 'Pay when you receive your order',
              icon: Icons.money,
              isSelected: selectedPaymentIndex == 0,
              onTap: () => setState(() => selectedPaymentIndex = 0),
            ),
            PaymentMethodCard(
              title: 'eSewa',
              subtitle: 'Coming Soon',
              icon: Icons.account_balance_wallet,
              isSelected: selectedPaymentIndex == 1,
              onTap: () {}, // Disabled for now
            ),
            PaymentMethodCard(
              title: 'Khalti',
              subtitle: 'Coming Soon',
              icon: Icons.wallet,
              isSelected: selectedPaymentIndex == 2,
              onTap: () {}, // Disabled for now
            ),
            const SizedBox(height: AppSpacing.lg),

            // Order Summary Section
            _SectionTitle(title: 'Order Summary'),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                border: Border.all(color: AppColors.dividerLight),
              ),
              child: Column(
                children: [
                  const _SummaryItem(label: 'Burger King Janakpur', value: '2 items'),
                  const Divider(height: 24),
                  const _SummaryItem(label: 'Subtotal', value: 'NPR 810'),
                  const _SummaryItem(label: 'Delivery Fee', value: 'NPR 50'),
                  const _SummaryItem(label: 'Service Fee', value: 'NPR 20'),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total Amount',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text(
                        'NPR 880',
                        style: TextStyle(
                          fontWeight: FontWeight.bold, 
                          fontSize: 18,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            
            PrimaryButton(
              label: 'Place Order',
              onPressed: () {
                // Mock placing order
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) => const Center(
                    child: CircularProgressIndicator(),
                  ),
                );
                
                Future.delayed(const Duration(seconds: 2), () {
                  if (context.mounted) {
                    context.pop(); // Close loading dialog
                    context.go('/order/ORD123/track');
                  }
                });
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm, left: 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondaryLight)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
