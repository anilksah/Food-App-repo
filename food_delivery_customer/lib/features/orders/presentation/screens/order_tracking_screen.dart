import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:food_delivery_customer/core/theme/colors.dart';
import 'package:food_delivery_customer/core/theme/spacing.dart';
import 'package:food_delivery_customer/features/orders/presentation/widgets/order_status_stepper.dart';

class OrderTrackingScreen extends StatelessWidget {
  final String orderId;
  
  const OrderTrackingScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Track Order #$orderId'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: Column(
        children: [
          // Map Placeholder
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              color: Colors.blue[50],
              child: Stack(
                alignment: Alignment.center,
                children: [
                   // Mock Map Elements
                  Icon(Icons.map, size: 100, color: Colors.blue.withValues(alpha: 0.2)),
                  const Positioned(
                    top: 100,
                    left: 100,
                    child: Icon(Icons.location_on, color: AppColors.primary, size: 40),
                  ),
                  const Positioned(
                    bottom: 120,
                    right: 80,
                    child: Icon(Icons.directions_bike, color: AppColors.secondary, size: 36),
                  ),
                ],
              ),
            ),
          ),
          
          // Order Status Panel
          Expanded(
            flex: 4,
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(AppSpacing.radiusLg)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Rider Info
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 24,
                          backgroundColor: AppColors.secondary,
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Ram Bahadur',
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              Text(
                                'Your Delivery Partner',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.phone, color: AppColors.success),
                          onPressed: () {},
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.success.withValues(alpha: 0.1),
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Divider(),
                    ),
                    
                    // Status Stepper
                    const OrderStatusStepper(
                      currentStatus: 'ACCEPTED',
                      statuses: [
                        {'id': 'PLACED', 'title': 'Order Placed', 'subtitle': '12:30 PM'},
                        {'id': 'ACCEPTED', 'title': 'Order Accepted', 'subtitle': '12:35 PM'},
                        {'id': 'PICKED', 'title': 'Out for Delivery', 'subtitle': 'Pending'},
                        {'id': 'DELIVERED', 'title': 'Delivered', 'subtitle': 'Pending'},
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
