import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:food_delivery_customer/core/theme/colors.dart';
import 'package:food_delivery_customer/core/theme/spacing.dart';
import 'package:food_delivery_customer/shared/widgets/cards/restaurant_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> categories = ['All', 'Burger', 'Pizza', 'Nepali', 'Chinese', 'Indian', 'Bakery'];
  int selectedCategoryIndex = 0;

  final List<Map<String, dynamic>> mockRestaurants = [
    {
      'id': '1',
      'name': 'Burger King Janakpur',
      'imageUrl': 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=800&q=80',
      'rating': 4.5,
      'deliveryTime': '25-30 min',
      'categories': ['Fast Food', 'Burger', 'American'],
    },
    {
      'id': '2',
      'name': 'The Pizza Factory',
      'imageUrl': 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=800&q=80',
      'rating': 4.2,
      'deliveryTime': '35-40 min',
      'categories': ['Pizza', 'Italian', 'Vegetarian'],
    },
    {
      'id': '3',
      'name': 'Mithila Bhojanalaya',
      'imageUrl': 'https://images.unsplash.com/photo-1546833999-b9f581a1996d?w=800&q=80',
      'rating': 4.8,
      'deliveryTime': '20-25 min',
      'categories': ['Nepali', 'Thali', 'Local'],
    },
    {
      'id': '4',
      'name': 'Everest MoMo House',
      'imageUrl': 'https://images.unsplash.com/photo-1625220194771-7ebdea0b70b9?w=800&q=80',
      'rating': 4.6,
      'deliveryTime': '15-20 min',
      'categories': ['MoMo', 'Chinese', 'Fast Food'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Deliver to',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppColors.textSecondaryLight,
                  ),
            ),
            Row(
              children: [
                const Icon(Icons.location_on, size: 16, color: AppColors.primary),
                const SizedBox(width: 4),
                Text(
                  'Janakpur Dham, Nepal',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Icon(Icons.keyboard_arrow_down, size: 16),
              ],
            ),
          ],
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () => context.push('/cart'),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    '2',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search for food, restaurants...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                  child: const Icon(Icons.tune, color: Colors.white, size: 20),
                ),
                fillColor: AppColors.dividerLight.withValues(alpha: 0.3),
              ),
            ),
          ),
          
          // Categories
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: AppSpacing.md),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final isSelected = selectedCategoryIndex == index;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(categories[index]),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        selectedCategoryIndex = index;
                      });
                    },
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textPrimaryLight,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                );
              },
            ),
          ),
          
          const SizedBox(height: AppSpacing.md),
          
          // Restaurant List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              itemCount: mockRestaurants.length,
              itemBuilder: (context, index) {
                final restaurant = mockRestaurants[index];
                return RestaurantCard(
                  name: restaurant['name'],
                  imageUrl: restaurant['imageUrl'],
                  rating: restaurant['rating'],
                  deliveryTime: restaurant['deliveryTime'],
                  categories: List<String>.from(restaurant['categories']),
                  onTap: () => context.push('/restaurant/${restaurant['id']}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
