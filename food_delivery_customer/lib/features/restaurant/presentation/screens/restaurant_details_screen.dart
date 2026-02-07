import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:food_delivery_customer/core/theme/colors.dart';
import 'package:food_delivery_customer/core/theme/spacing.dart';
import 'package:food_delivery_customer/shared/widgets/cards/menu_item_card.dart';

class RestaurantDetailsScreen extends StatelessWidget {
  final String restaurantId;
  
  const RestaurantDetailsScreen({super.key, required this.restaurantId});

  @override
  Widget build(BuildContext context) {
    // Mock restaurant data
    final restaurantName = restaurantId == '1' ? 'Burger King Janakpur' : 'The Pizza Factory';
    
    final List<Map<String, dynamic>> menuItems = [
      {
        'name': 'Classic Whopper Burger',
        'description': 'Our signature Whopper with flame-grilled beef patty, fresh tomatoes, lettuce, mayo, ketchup, crunchy pickles, and sliced onions on a toasted sesame seed bun.',
        'price': 450.0,
        'imageUrl': 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=400&q=80',
        'isVegetarian': false,
      },
      {
        'name': 'Paneer King Burger',
        'description': 'Crispy paneer patty, juicy tomatoes, fresh lettuce, and creamy mayonnaise.',
        'price': 380.0,
        'imageUrl': 'https://images.unsplash.com/photo-1619194472461-a4197678bb1e?w=400&q=80',
        'isVegetarian': true,
      },
      {
        'name': 'Golden Fries (Large)',
        'description': 'Hot, crispy, and golden brown.',
        'price': 180.0,
        'imageUrl': 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=400&q=80',
        'isVegetarian': true,
      },
      {
        'name': 'Chocolate Milkshake',
        'description': 'Rich and creamy chocolate milkshake.',
        'price': 250.0,
        'imageUrl': 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=400&q=80',
        'isVegetarian': true,
      },
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Sticky Header with Image
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                restaurantName,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(color: Colors.black, blurRadius: 4)],
                ),
              ),
              background: Image.network(
                'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=800&q=80',
                fit: BoxFit.cover,
                color: Colors.black.withValues(alpha: 0.3),
                colorBlendMode: BlendMode.darken,
              ),
            ),
          ),
          
          // Restaurant Info
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        '4.5 (500+ ratings)',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const Spacer(),
                      const Icon(Icons.timer, color: AppColors.primary, size: 20),
                      const SizedBox(width: 4),
                      const Text('25-30 min'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),
                  Text(
                    'Best Sellers',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),
          ),
          
          // Menu List
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = menuItems[index];
                  return Column(
                    children: [
                      MenuItemCard(
                        name: item['name'],
                        description: item['description'],
                        price: item['price'],
                        imageUrl: item['imageUrl'],
                        isVegetarian: item['isVegetarian'],
                        onAddTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Added ${item['name']} to cart')),
                          );
                        },
                      ),
                      if (index < menuItems.length - 1)
                        const Divider(height: 1),
                    ],
                  );
                },
                childCount: menuItems.length,
              ),
            ),
          ),
          
          // Bottom Padding
          const SliverToBoxAdapter(
            child: SizedBox(height: 100),
          ),
        ],
      ),
      // View Cart Floating Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/cart'),
        label: const Text('View Cart (2 items)'),
        icon: const Icon(Icons.shopping_bag),
        backgroundColor: AppColors.primary,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
